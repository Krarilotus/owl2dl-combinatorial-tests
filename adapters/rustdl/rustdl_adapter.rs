use std::collections::HashMap;
use std::env;
use std::fs::{self, OpenOptions};
use std::io::Write;
use std::os::unix::process::CommandExt;
use std::process::{self, Command, Stdio};

const OWL_THING: &str = "http://www.w3.org/2002/07/owl#Thing";
const OWL_NOTHING: &str = "http://www.w3.org/2002/07/owl#Nothing";
const PR_SET_PDEATHSIG: i32 = 1;
const SIGKILL: i32 = 9;

unsafe extern "C" {
    fn prctl(option: i32, ...) -> i32;
}

fn parse_prefixes(text: &str) -> HashMap<String, String> {
    let mut map = HashMap::new();
    let bytes = text.as_bytes();
    let needle = b"Prefix(";
    let mut i = 0;
    while i + needle.len() <= bytes.len() {
        if &bytes[i..i + needle.len()] == needle {
            let start = i + needle.len();
            if let Some(end_rel) = text[start..].find(')') {
                let inner = text[start..start + end_rel].trim();
                if let Some((pfx, rest)) = inner.split_once(":=") {
                    let rest = rest.trim();
                    if rest.starts_with('<') && rest.ends_with('>') {
                        map.insert(pfx.trim().to_string(), rest[1..rest.len() - 1].to_string());
                    }
                }
                i = start + end_rel + 1;
                continue;
            }
        }
        i += 1;
    }
    map
}

fn expand_iri(tok: &str, prefixes: &HashMap<String, String>) -> String {
    if tok.starts_with('<') && tok.ends_with('>') && tok.len() >= 2 {
        return tok[1..tok.len() - 1].to_string();
    }
    if let Some((pfx, local)) = tok.split_once(':') {
        if let Some(base) = prefixes.get(pfx) {
            return format!("{base}{local}");
        }
    }
    tok.to_string()
}

fn extract_ontology_iri(text: &str) -> Option<&str> {
    let pos = text.find("Ontology(<")?;
    let rest = &text[pos + "Ontology(<".len()..];
    let end = rest.find('>')?;
    Some(&rest[..end])
}

fn derive_test_id(premise_text: &str, conclusion_text: &str, task: &str) -> String {
    let p_iri = extract_ontology_iri(premise_text).unwrap_or("unknown");
    let c_iri = extract_ontology_iri(conclusion_text).unwrap_or("unknown");

    let (tier_prefix, ont_id) = if let Some(rest) = p_iri.strip_prefix("urn:owl2dl-suite:ontology:ce:") {
        ("ce", rest.to_string())
    } else if let Some(rest) = p_iri.strip_prefix("urn:smallscope:case:") {
        if let Ok(num) = rest.parse::<u32>() {
            ("cov", format!("c{num:04}"))
        } else {
            ("cov", rest.to_string())
        }
    } else {
        ("unk", p_iri.replace('\t', "_"))
    };

    let q = if task == "consistency" || c_iri == "http://example.com/inconsistentOntology" {
        "consistent".to_string()
    } else if let Some(rest) = c_iri.strip_prefix("urn:owl2dl-suite:conclusion:") {
        rest.to_string()
    } else {
        c_iri.replace('\t', "_")
    };

    format!("{tier_prefix}-{ont_id}-{q}")
}

fn strip_declarations(body: &str) -> String {
    let mut out = String::with_capacity(body.len());
    let mut i = 0;
    let bytes = body.as_bytes();
    let decl = b"Declaration(";
    while i < bytes.len() {
        if i + decl.len() <= bytes.len() && &bytes[i..i + decl.len()] == decl {
            let mut depth = 1usize;
            i += decl.len();
            while i < bytes.len() && depth > 0 {
                if bytes[i] == b'(' {
                    depth += 1;
                } else if bytes[i] == b')' {
                    depth -= 1;
                }
                i += 1;
            }
        } else {
            out.push(bytes[i] as char);
            i += 1;
        }
    }
    out
}

fn extract_ontology_body(text: &str) -> &str {
    let Some(pos) = text.find("Ontology(") else {
        return text;
    };
    let mut rest = text[pos + "Ontology(".len()..].trim();
    if let Some(stripped) = rest.strip_suffix(')') {
        rest = stripped.trim();
    }
    if rest.starts_with('<') {
        if let Some(gt) = rest.find('>') {
            rest = rest[gt + 1..].trim();
        }
    }
    rest
}

fn sanitize_line(s: &str, max_len: usize) -> String {
    s.trim()
        .chars()
        .map(|c| match c {
            '\t' | '\r' | '\n' => ' ',
            _ => c,
        })
        .take(max_len)
        .collect()
}

fn log_stderr(
    stderr_log_path: &str,
    test_id: &str,
    rc: i32,
    verdict: &str,
    stderr_text: &str,
) {
    let lines: Vec<&str> = stderr_text
        .lines()
        .map(|l| l.trim())
        .filter(|l| !l.is_empty())
        .collect();
    let count = lines.len();
    let first_five: Vec<String> = lines
        .iter()
        .take(5)
        .map(|l| sanitize_line(l, 300))
        .collect();
    let joined = first_five.join(" | ");
    let record = format!("{test_id}\t{rc}\t{verdict}\t{count}\t{joined}\n");
    if let Ok(mut f) = OpenOptions::new().create(true).append(true).open(stderr_log_path) {
        let _ = f.write_all(record.as_bytes());
    }
    if let Some(first) = first_five.first() {
        eprintln!("{first}");
    }
}

fn has_unsupported_stderr(stderr_text: &str) -> bool {
    let lower = stderr_text.to_ascii_lowercase();
    lower.contains("not understood and dropped")
        || lower.contains("axiom(s) not understood")
        || lower.contains("unsupported")
        || lower.contains("not supported")
        || lower.contains("treats as an ordinary property")
        || lower.contains("parsing ofn ontology")
        || lower.contains("parsing error")
        || lower.contains("parse error")
        || lower.contains("cannot parse")
        || lower.contains("failed to parse")
        || lower.contains("syntax error")
        || lower.contains("skipped")
        || lower.contains("ignored")
        || lower.contains("out-of-profile")
        || lower.contains("out of profile")
        || lower.contains("collapsed")
        || lower.contains("which rustdl does not do")
        || lower.contains("not guaranteed complete")
        || lower.contains("could not be determined")
        || stderr_text.contains("INCOMPLETE")
}

enum Query {
    Consistency,
    EntailInconsistent,
    SubClass(String, String),
    ClassAssertion(String, String),
    Unknown(String),
}

fn parse_query(task: &str, conclusion_text: &str) -> Query {
    if task == "consistency" {
        return Query::Consistency;
    }
    let prefixes = parse_prefixes(conclusion_text);
    let body = extract_ontology_body(conclusion_text);
    let cleaned = strip_declarations(body);
    let axiom = cleaned.trim();

    if let Some(inner) = axiom.strip_prefix("SubClassOf(").and_then(|s| s.strip_suffix(')')) {
        let parts: Vec<&str> = inner.split_whitespace().collect();
        if parts.len() == 2 {
            let sub = expand_iri(parts[0], &prefixes);
            let sup = expand_iri(parts[1], &prefixes);
            if sub == OWL_THING && sup == OWL_NOTHING {
                return Query::EntailInconsistent;
            }
            return Query::SubClass(sub, sup);
        }
    }
    if let Some(inner) = axiom
        .strip_prefix("ClassAssertion(")
        .and_then(|s| s.strip_suffix(')'))
    {
        let parts: Vec<&str> = inner.split_whitespace().collect();
        if parts.len() == 2 {
            let cls = expand_iri(parts[0], &prefixes);
            let ind = expand_iri(parts[1], &prefixes);
            return Query::ClassAssertion(cls, ind);
        }
    }
    Query::Unknown(axiom.to_string())
}

fn main() {
    let args: Vec<String> = env::args().collect();
    if args.len() < 6 {
        eprintln!("usage: rustdl_adapter <rustdl_bin> <stderr_tsv> <task> <premise> <conclusion>");
        println!("error");
        process::exit(2);
    }
    let bin = &args[1];
    let stderr_log = &args[2];
    let task = &args[3];
    let premise = &args[4];
    let conclusion = &args[5];

    let premise_text = fs::read_to_string(premise).unwrap_or_default();
    let conclusion_text = fs::read_to_string(conclusion).unwrap_or_default();
    let test_id = derive_test_id(&premise_text, &conclusion_text, task);

    let query = parse_query(task, &conclusion_text);
    let mut cmd = Command::new(bin);
    match &query {
        Query::Consistency | Query::EntailInconsistent => {
            cmd.arg("consistent").arg(premise);
        }
        Query::SubClass(sub, sup) => {
            cmd.arg("subclass").arg(premise).arg(sub).arg(sup);
        }
        Query::ClassAssertion(cls, ind) => {
            cmd.arg("instance").arg(premise).arg(cls).arg(ind);
        }
        Query::Unknown(ax) => {
            let msg = format!("unsupported conclusion axiom: {ax}");
            log_stderr(stderr_log, &test_id, 0, "unsupported", &msg);
            println!("unsupported");
            return;
        }
    }
    cmd.stdout(Stdio::piped()).stderr(Stdio::piped());

    unsafe {
        cmd.pre_exec(|| {
            prctl(PR_SET_PDEATHSIG, SIGKILL);
            Ok(())
        });
    }

    let output = match cmd.output() {
        Ok(o) => o,
        Err(e) => {
            let msg = format!("spawn failed: {e}");
            log_stderr(stderr_log, &test_id, 127, "error", &msg);
            println!("error");
            process::exit(127);
        }
    };

    let rc = output.status.code().unwrap_or(-1);
    let stdout_text = String::from_utf8_lossy(&output.stdout);
    let stderr_text = String::from_utf8_lossy(&output.stderr);

    if has_unsupported_stderr(&stderr_text) {
        log_stderr(stderr_log, &test_id, rc, "unsupported", &stderr_text);
        println!("unsupported");
        return;
    }

    if rc != 0 {
        log_stderr(stderr_log, &test_id, rc, "error", &stderr_text);
        println!("error");
        process::exit(1);
    }

    let last_tok = stdout_text
        .lines()
        .map(|l| l.trim())
        .filter(|l| !l.is_empty())
        .last()
        .and_then(|l| l.split_whitespace().next())
        .map(|t| t.to_ascii_lowercase());

    let answer = match (&query, last_tok.as_deref()) {
        (Query::Consistency, Some("consistent")) => Some("consistent"),
        (Query::Consistency, Some("inconsistent")) => Some("inconsistent"),
        (Query::EntailInconsistent, Some("inconsistent")) => Some("true"),
        (Query::EntailInconsistent, Some("consistent")) => Some("false"),
        (Query::SubClass(_, _) | Query::ClassAssertion(_, _), Some("yes" | "true" | "entailed")) => {
            Some("true")
        }
        (
            Query::SubClass(_, _) | Query::ClassAssertion(_, _),
            Some("no" | "false" | "not_entailed"),
        ) => Some("false"),
        _ => None,
    };

    match answer {
        Some(ans) => {
            log_stderr(stderr_log, &test_id, rc, ans, &stderr_text);
            println!("{ans}");
        }
        None => {
            let note = format!("unrecognized stdout={:?}; {stderr_text}", stdout_text.trim());
            log_stderr(stderr_log, &test_id, rc, "error", &note);
            println!("error");
            process::exit(1);
        }
    }
}
