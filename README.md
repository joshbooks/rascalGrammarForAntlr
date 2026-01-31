The extant rascal grammar for csvs is significantly more sophistiquated than the antlr grammar I propose to transmogrify into rascal. Why would I do such an elaborate thing in service of such a counterintuitive end? Well because antlr has so many more grammars written for it than rascal does because the good Professor Terence Parr at my alma mater USF is a beast. On the other hand rascal has all sorts of cool stuff you can do with grammars once they’re defined. So given that writing the grammar is always the hard part I propose to stand on the shoulders of giants rather than doing the hard part all over again.

Evidence of how much cool stuff rascal can do with a given grammar is evidenced in this project as well. The idea is that once I have a rascal grammar for a given language I can then provide a few logical Abstract Syntax Tree transformations that have been sufficiently anonymized and turn any input program in a given language expressing logic that is covered by the transformations defined (anything that can be logically represented by a series of Abstract Syntax Tree pattern expressions and substitutions) into an output program in an arbitrary other languare expressing that same logic. Language here can be generalized into a tuple of language/tech-stack, to account for the practical matter that the tech stack will necessarily result in different logical structures throughout your codebase. 

My proposal for the order of transformations in the language/tech-stack to language/tech-stack case:
 - Bottom up visit pattern that does very very literal translation of logic from language/tech-stack to language/tech-stack
 - Any nodes that are not included here result in a fatal error because it means the program was not able to be fully translated. Include details about tree structures that were not covered by the applicable transformation
 - Bottom up visit pattern that makes things more idiomatic, so like turning the very verbose golang for-loop patterns into the more tense python comprehension patterns
 - Top down visit pattern to refactor into language/tech-stack specific code structures
 - Re-run bottom up visit pattern to make things more idiomatic to account for logic being grouped differently

For the purpose of this MVP (Minimum Viable Product) I will very lazily be only defining step 1 wherein we write a painfully literal translation of logical intent in one language into another. For rascal specifically I anticipate bracketing and lexing to be significant idiom and/or refactoring steps, not quite sure which yet. 

One of the big motivations of this effort is a frustration with the state of discourse of what languages/tech-stacks do what better. It seems to be mostly be either pontificating about why this langues/teh-stack does things "correctly" or very inexpert attempts to translate an idea across language/tech-stacks. Why not just define the literal Abstract Syntax Tree translations you're talking about so we can just observe the results?

One of the other big motivations is my frustration with having to do the same shit over and over agin in all these different private codebases. How many stripe clients have been written in San Francisco this year alone? A few hundred? Low Thousands? And how many of those engineers had done it a few times before? And how much do you have to pay engineers to do this work?

The problem is even worse with Iac (Infrastructure as Code), which is almost always in private repositories, to the extent that all you can find online is the documentation and a few trivial examples. This is one of many reasons LLMs struggle to produce even vaguely plausible Iac projects.

Anyways, on with the show.
