module MinimumAntlrGrammar

start syntax GrammarSpec
        = GrammarDecl Rules;

syntax Rules
        = RuleSpec*;

// test for now
syntax RuleSpec
    = ParserRuleSpec
    | LexerRuleSpec
    ;

syntax ParserRuleSpec
        = RULE_REF ":" AltList ";"
        ;

syntax LexerRuleSpec
        = TOKEN_REF ":" LexerAltList ";"
        ;

syntax Block
        = "(" AltList ")"
        ;

syntax LexerBlock
    = "(" LexerAltList ")"
    ;

// worth noting that rascal has some *ahem* syntactic sugar
// for lists, iterSep: "{" Sym symbol Sym sep "}" "+" (similar for star)
// where you just put the symbol and a separator rather than having
// do do the annoying pump priming regex thing where you would say
// sym Symbol "{" Sym sep Sym symbol "}" "+"
// so that's an important mapping step
syntax AltList
        = {Alternative "|"}*
        ;

syntax LexerAltList
        = {LexerAlt "|"}*
        ;

syntax Alternative
        = Element+
        | // allow empty alternatives
        ;

syntax LexerAlt
    = LexerElements
    |
    // explicitly allow empty alts
    ;

syntax LexerElements
    = LexerElement+
    |
    ;

syntax Element
        = Atom
        | Ebnf
        ;
/**       TerminalDef
        | Block
        | NotSet
        | Ebnf
        ;**/

syntax LexerElement
        = LexerAtom EbnfSuffix?
        | LexerBlock EbnfSuffix?
        ;

syntax Atom
        = TerminalDef
        | NotSet
        ;

syntax LexerAtom
        = TerminalDef
        | NotSet
        | LEXER_CHAR_SET
        ;

// OK, so antrl handles '[' characters in a way that is absolutely buck
// wild, I would very much like to not do that
syntax LEXER_CHAR_SET
        = "[" LEXER_CHAR_SET_BODY "]"
        ;

// antlr makes it much fancier, keeping it simple for now
lexical LEXER_CHAR_SET_BODY
        = ![\]] +
        ;
// --------------------
// Inverted element set
syntax NotSet
    = "~" SetElement
    | "~" BlockSet
    ;

syntax BlockSet
    = "(" {SetElement "|"}+ ")"
    ;

syntax SetElement
    = TOKEN_REF
    | StringLiteral
//    | characterRange
    | LEXER_CHAR_SET
    ;

syntax Ebnf
    = Block BlockSuffix?
    ;

syntax BlockSuffix
    = EbnfSuffix
    ;

syntax EbnfSuffix
    = "?" "?"?
    | "*" "?"?
    | "+" "?"?
    ;

syntax TerminalDef
        = TOKEN_REF 
        | StringLiteral
        ;

syntax GrammarDecl 
        = GrammarType Identifier ";"
        ;

syntax GrammarType
        = "lexer" "grammar"
        | "parser" "grammar"
        | "grammar"
        ;

syntax Identifier
        = RULE_REF
        | TOKEN_REF
        ;

// in antlr STRING_LITERAL is a lexical but rascal treats string
// literals as syntactic, so let's go with that for now
// actually let's test if making it a lexical lets us jam
// random strings into the file
// it does not, guess it's time to make a super simple ruleSpec
lexical StringLiteral
        = "\'" StringContents* "\'";

// keeping escape sequence stupid simple right now
lexical StringContents
        = escapeSequence: '\\' [btnfr\"\'\\]
        | stringChar:     ![\'\r\n\\]
        ;

// these are weirdly implicit in antlrv4?
// but it seems like this is the basic formula
lexical TOKEN_REF
        = [A-Z] [0-9 A-Z _ a-z]*;

lexical RULE_REF
        = [a-z] [0-9 A-Z _ a-z]*;

lexical Comment
        = [/][*] MultiLineCommentBodyToken* [*][/]
        | "//" ![\n]* [\n]
        ;

lexical MultiLineCommentBodyToken
        = ![*]
        | Asterisk
        ;

lexical Asterisk = [*] !>> [/];

layout LAYOUTLIST = LAYOUT* !>> [\ \t\n\r];

lexical LAYOUT
        = whitespace: [\ \t\n\r]
        | @category="comment" comment: Comment
        ;
