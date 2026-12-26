{smcl}
{* *! version 2.0.7  27dec2026}{...}
{vieweralsosee "[R] net" "help net"}{...}
{vieweralsosee "[R] ssc" "help ssc"}{...}
{vieweralsosee "[R] search" "help search"}{...}
{viewerjumpto "Syntax" "usepackage##syntax"}{...}
{viewerjumpto "Description" "usepackage##description"}{...}
{viewerjumpto "Options" "usepackage##options"}{...}
{viewerjumpto "Ancillary files" "usepackage##ancillary"}{...}
{viewerjumpto "GitHub packages" "usepackage##github"}{...}
{viewerjumpto "GitHub data" "usepackage##data"}{...}
{viewerjumpto "Pairing with require" "usepackage##require"}{...}
{viewerjumpto "Remarks" "usepackage##remarks"}{...}
{viewerjumpto "Examples" "usepackage##examples"}{...}
{viewerjumpto "Stored results" "usepackage##results"}{...}
{viewerjumpto "Author" "usepackage##author"}{...}
{hline}
help for {hi:usepackage}{right:v 2.0.7}
{hline}

{title:Title}

{p 4 8 2}
{bf:usepackage} {hline 2} find, verify, and install the user-written packages
(and data) a do-file needs


{marker syntax}{title:Syntax}

{p 8 15 2}
{cmd:usepackage} {it:pkgname} [{it:pkgname} ...]
[{cmd:,} {it:options}]

{p 8 15 2}
{cmd:usepackage} {it:pkgname} {cmd:,} {cmdab:git:hub(}{it:owner/repo}{cmd:)}
[{it:options}]

{p 8 15 2}
{cmd:usepackage} [{cmd:*}] {cmd:,} {cmdab:git:hub(}{it:owner}{cmd:)}
{c -} list the packages in an account or a repository

{p 8 15 2}
{cmd:usepackage} {cmd:,} {cmd:data(}{it:owner/repo}{cmd:)}
[{cmd:files(}{it:filelist}{cmd:)} {it:options}]

{p 8 15 2}
{cmd:usepackage} {cmd:,} {cmd:scan(}{it:filename}{cmd:)}

{synoptset 24 tabbed}{...}
{synopthdr}
{synoptline}
{syntab:Which packages}
{synopt :{cmdab:u:pdate}}reinstall the listed packages even if already present{p_end}
{synopt :{cmdab:near:est}}when nothing matches, offer the first package {cmd:net search} returned{p_end}
{synopt :{cmd:from(}{it:url}{cmd:)}}install from this net source, skipping the search{p_end}

{syntab:Confirmation and reporting}
{synopt :{cmdab:noconf:irm}}accept inferred matches without asking{p_end}
{synopt :{cmdab:dry:run}}report what would happen; install nothing{p_end}

{syntab:Ancillary files}
{synopt :{cmdab:noanc:illary}}do {it:not} fetch ancillary files (default is to fetch them){p_end}

{syntab:GitHub}
{synopt :{cmdab:git:hub(}{it:owner/repo}{cmd:)}}install a package from a GitHub repository, or from {it:owner} alone to search that account{p_end}
{synopt :{cmdab:gho:wner(}{it:owners}{cmd:)}}accounts to search when a name is on neither SSC nor the catalogue{p_end}
{synopt :{cmd:data(}{it:owner/repo}{cmd:)}}fetch data files from a GitHub repository{p_end}
{synopt :{cmdab:f:iles(}{it:filelist}{cmd:)}}which repository files to fetch{p_end}
{synopt :{cmdab:br:anch(}{it:name}{cmd:)}}branch to try first; {cmd:main}, then {cmd:master}, are tried after it{p_end}
{synopt :{cmd:into(}{it:dir}{cmd:)}}directory to fetch data into (default: current); created if missing{p_end}
{synopt :{cmdab:use:it}}load the fetched dataset when exactly one was fetched{p_end}
{synopt :{cmd:clear}}with {cmd:useit}, allow unsaved data in memory to be replaced{p_end}

{syntab:Auditing a do-file}
{synopt :{cmd:scan(}{it:filename}{cmd:)}}report commands in a do-file that do not resolve{p_end}
{synoptline}


{marker description}{title:Description}

{p 4 4 2}
{cmd:usepackage} takes a list of user-written packages a do-file needs and makes
sure they are installed, so a shared do-file needs no separate {helpb ssc:ssc install} and {helpb net:net install} commands and no
instructions to run {helpb findit}.

{p 4 4 2}
For each name it works through, in order: is it already installed; is it on
{browse "http://repec.org/bocode/s/sscsubmit.html":SSC}; and failing that, is it listed
in the {helpb net_search:net search} catalogue (which covers the
{it:Stata Journal} and the {it:Stata Technical Bulletin}). It reports what it
found, what it skipped, and why, and ends with a count of each result.

{p 4 4 2}
The name you ask for is often a {it:command} rather than a {it:package}:
{cmd:dropmiss} is in package {cmd:dm89_2}, and {cmd:bacon} is in
{cmd:st0197}. {cmd:usepackage} recognises that case, but because the mapping is
{it:inferred} it asks before installing (see {opt noconfirm} under
{help usepackage##options:Options}).

{p 4 4 2}
{cmd:usepackage} is partly inspired by the LaTeX command of the same name.

{p 4 4 2}
{cmd:usepackage} requires Stata 16 or newer.


{marker options}{title:Options}

{phang}
{cmdab:u:pdate} reinstalls each listed package even when it is already present.
Without it, an installed package is left alone and reported as such. Some requests are
never treated as installed, and their install runs every time: a package
whose command has another name, such as {cmd:dm89_2}, and any package requested
with {cmd:github()}. The installed copy is overwritten in place, not uninstalled
first, so if the reinstall fails (no network, a source that has moved) the copy
you had still works.

{phang}
{cmdab:near:est} widens the search: when neither a package of that name nor one
whose description mentions that command is found, {cmd:usepackage} offers the
first package that {cmd:net search} returned for the word. That match is a guess,
so it asks first, unless {opt noconfirm} is given.

{phang}
{cmd:from(}{it:url}{cmd:)} installs from a net source directly and skips
searching. Use it when you already know where a package is hosted.

{phang}
{cmdab:noconf:irm} accepts inferred matches without asking. Use it when running
unattended. In a batch run {cmd:usepackage} will {it:not} prompt: without
{opt noconfirm} an inferred match is reported and left uninstalled, rather than
hanging on a question nobody can answer.

{phang}
{cmdab:dry:run} reports what would be installed, from where, and whether
ancillary files are involved, without changing anything. It is useful for checking a
do-file's dependency list before handing it to someone. An inferred match is
counted as it would be in a real unattended run: awaiting confirmation
({cmd:r(ndefer)}) unless {opt noconfirm} is also given, in which case it counts
as resolvable ({cmd:r(nok)}).

{phang}
{cmdab:noanc:illary} suppresses ancillary files. See
{help usepackage##ancillary:Ancillary files}.

{phang}
{cmdab:git:hub(}{it:owner/repo}{cmd:)} installs a package from a GitHub
repository. See {help usepackage##github:GitHub packages}.

{phang}
{cmd:data(}{it:owner/repo}{cmd:)}, {cmdab:f:iles()}, {cmd:into()},
{cmdab:use:it} fetch data. See {help usepackage##data:GitHub data}.

{phang}
{cmd:clear} goes with {cmdab:use:it}, which replaces the data in memory. If
those data have unsaved changes, {cmd:usepackage} stops with error 4 ("no; data
in memory would be lost") before fetching anything, just as {helpb use} would;
{cmd:clear} allows it. Data loaded from a CSV or Excel file count as
unsaved, so a second {cmd:useit} in a row needs {cmd:clear}.

{phang}
{cmdab:br:anch(}{it:name}{cmd:)} names the branch to try first. If nothing is
found there, {cmd:main} and then {cmd:master} are tried. An install and a data
download both show the branch they used.

{phang}
{cmd:scan(}{it:filename}{cmd:)} reads a do-file and lists the commands in it that
do not resolve on this machine, so you can see what a collaborator would be
missing before you send it. It reports; it never installs. Programs the
do-file defines itself, {cmd:end}, the contents of {cmd:mata} and {cmd:python}
blocks, comments that begin a line, and lines that only continue the one before ({cmd:///}, or
anything up to the {cmd:;} under {cmd:#delimit ;}) are not reported. Only the
first word of each command line is checked, so a command that follows a prefix
such as {cmd:by ...:} is not looked at.


{marker ancillary}{title:Ancillary files}

{p 4 4 2}
{it:Installation files} are copied onto
your adopath by {helpb net install}. {it:Ancillary files} are not: they arrive
only with {helpb net get}, and they are saved in the {bf:current directory}. Which is
which is decided by extension: {cmd:.ado}, {cmd:.sthlp}, {cmd:.mata},
{cmd:.py} and friends are installed; {cmd:.do}, {cmd:.dta}, {cmd:.csv},
{cmd:.xlsx}, {cmd:.html}, {cmd:.js} are ancillary. A file marked with a capital
{cmd:F} in the package file is always installed.

{p 4 4 2}
This is why {cmd:findit spmap} offers two separate links, and why
{cmd:net describe st0535} lists 2 installation files against 26 ancillary ones
(the {cmd:flowbca} examples and their datasets).

{p 4 4 2}
{cmd:usepackage} fetches ancillary files {bf:by default}, on the view that you probably want the worked examples that a package author
provides. It says how many the package lists.  When an ancillary file has the name
of a different file that is already in the current directory, {cmd:usepackage} first
saves a copy of your file, such as {cmd:notes_earlier_20261227_101500.do}, and names it
in the output.  An install fails when an ancillary file is missing at the source;
{opt noancillary} then installs the rest. Specify {opt noancillary} to skip them, in which case it
reports how many exist and how to get them later:

{p 8 8 2}{cmd:. usepackage flowbca, noconfirm noancillary}{p_end}
{p 8 8 2}{cmd:      26 ancillary file(s) available; noancillary specified, so they were not fetched}{p_end}
{p 8 8 2}{cmd:      to get them later:}{p_end}
{p 8 8 2}{cmd:          net get st0535, from("http://www.stata-journal.com/software/sj18-3")}{p_end}

{p 4 4 2}
For a package from SSC the command is {cmd:ssc install} {it:pkg}{cmd:, all replace}.

{p 4 4 2}
{opt noancillary} is worth reaching for when you are installing into a working
directory you would rather not fill with example datasets.


{marker github}{title:GitHub packages}

{p 4 4 2}
{cmd:github()} installs from a GitHub repository. A repository is installable
when it contains a {cmd:stata.toc} and a {it:pkgname}{cmd:.pkg} manifest;
{cmd:usepackage} probes for them rather than making you work out the exact raw
URL. It tries branch {cmd:main} then {cmd:master}, and at each branch looks at
the repository root and then in {cmd:ado/}, {cmd:src/}, {cmd:stata/} and
{cmd:code/}.

{p 4 4 2}
All of these are accepted:

{p 8 8 2}{cmd:. usepackage applyvarlabels, github("ericabooth/applyvarlabels-stata-public")}{p_end}
{p 8 8 2}{cmd:. usepackage sparkta2, github("ericabooth/sparkta2-stata-public")}{p_end}
{p 8 8 2}{cmd:. usepackage mypkg, github("https://github.com/owner/repo")}     // pasted URL{p_end}
{p 8 8 2}{cmd:. usepackage mypkg, github("https://github.com/owner/repo/tree/main")}{p_end}
{p 8 8 2}{cmd:. usepackage mypkg, github("owner/repo.git")}{p_end}
{p 8 8 2}{cmd:. usepackage mypkg, github("owner/repo#dev")}                    // try this branch first{p_end}
{p 8 8 2}{cmd:. usepackage mypkg, github("owner/repo:ado")}                    // files are in ado/{p_end}

{p 4 4 2}
If no {cmd:stata.toc} turns up, {cmd:usepackage} says so and points you at
{cmd:data()}, since a repository of datasets is not a package.

{title:Searching a whole account}

{p 4 4 2}
You usually remember the command, not which repository it is in. Give
{cmd:github()} a bare {it:owner} and {cmd:usepackage} searches that account:

{p 8 8 2}{cmd:. usepackage editanything, github("ericabooth")}{p_end}
{p 8 8 2}{cmd:      searching repositories owned by ericabooth}{p_end}
{p 8 8 2}{cmd:      matched ericabooth/EditAnything-stata-public in owner ericabooth}{p_end}

{p 4 4 2}
It lists the account's repositories through the ordinary GitHub API (60
requests an hour; one request per 100 repositories, up to 1,000 repositories),
not the code-search API (about 10 a minute), then
narrows by name before probing anything: an exactly matching repository name
first, then names beginning with the package name, then names containing it.

{p 4 4 2}
A repository that contains {it:pkgname}{cmd:.pkg} was set up by its author to provide the
package, so it installs. A repository whose name looks right but has no
{it:pkgname}{cmd:.pkg} cannot be installed under that name; list what it contains
with {cmd:usepackage *, github("}{it:owner/repo}{cmd:")}.

{title:Listing the packages in an account or a repository}

{p 4 4 2}
Leave the package name off, or give {cmd:*}, and {cmd:github()} becomes a
catalogue rather than an install:

{p 8 8 2}{cmd:. usepackage, github("ericabooth")}{p_end}
{p 8 8 2}{cmd:. usepackage *, github("ericabooth")}     // the same thing{p_end}

{p 8 8 2}{cmd:      --------------------------------------------------------------}{p_end}
{p 8 8 2}{cmd:      package          repository                      branch}{p_end}
{p 8 8 2}{cmd:      --------------------------------------------------------------}{p_end}
{p 8 8 2}{cmd:      driveuse         driveuse-stata-public            main}{p_end}
{p 8 8 2}{cmd:      editanything     EditAnything-stata-public        main}{p_end}
{p 8 8 2}{cmd:      sparkta2         sparkta2-stata-public            main}{p_end}
{p 8 8 2}{cmd:      ...}{p_end}
{p 8 8 2}{cmd:      --------------------------------------------------------------}{p_end}

{p 4 4 2}
The package names come from each repository's {cmd:stata.toc}, which is what
{cmd:net install} itself reads, not from file names. The listing looks for
{cmd:stata.toc} where an install does: at the top of each repository and in
{cmd:ado/}, {cmd:src/}, {cmd:stata/} and {cmd:code/}.
Repositories with no {cmd:stata.toc} are counted but not listed. Point it at one
repository instead to see just that:

{p 8 8 2}{cmd:. usepackage *, github("ericabooth/sparkta2-stata-public")}{p_end}


{title:Searching your own accounts automatically}

{p 4 4 2}
If you keep packages on GitHub, name the accounts once and stop typing
{cmd:github()} at all. Put this in {helpb profile:profile.do}:

{p 8 8 2}{cmd:global usepackage_github "ericabooth yourorg"}{p_end}

{p 4 4 2}
and any name that is on neither SSC nor the {cmd:net search} catalogue is looked
for in those accounts, in order, before {cmd:usepackage} reports it as not found:

{p 8 8 2}{cmd:. usepackage mytool}{p_end}
{p 8 8 2}{cmd:      not found on SSC, and no match in the net search catalogue}{p_end}
{p 8 8 2}{cmd:      searching repositories owned by ericabooth}{p_end}
{p 8 8 2}{cmd:      matched ericabooth/mytool-repo in owner ericabooth}{p_end}
{p 8 8 2}{cmd:      installed from https://raw.githubusercontent.com/...}{p_end}

{p 4 4 2}
{cmd:ghowner()} does the same for one call without setting the global. Both mean
a single mixed list can span SSC, the Stata Journal, and your own repositories:

{p 8 8 2}{cmd:. usepackage fre dropmiss editanything sparkta2}{p_end}


{marker data}{title:GitHub data}

{p 4 4 2}
Plenty of the data a do-file needs is now stored in a GitHub repository rather than a
package. {cmd:data()} fetches it. Name the files you want:

{p 8 8 2}{cmd:. usepackage, data("datasets/gdp") files("data/gdp.csv") useit}{p_end}

{p 4 4 2}
or name none and {cmd:usepackage} finds every {cmd:.dta}, {cmd:.csv},
{cmd:.tsv}, {cmd:.xlsx}, {cmd:.xls} and {cmd:.txt} file, prints the first 20
names and the total, and asks before downloading them all. {opt noconfirm}
downloads them without asking; a batch run without it downloads nothing.
{cmd:useit} loads the result when exactly one file was fetched, choosing
{helpb use}, {helpb import delimited} or {helpb import excel} by extension. It
replaces the data in memory, so it stops with error 4 if they have unsaved
changes; add {cmd:clear} to allow it. Delimited files are read with
{cmd:bindquote(strict)}, so a quoted text field that contains a line break stays in
one row.

{p 4 4 2}
A fetched file that has the name of a different file already in {cmd:into()} replaces
it, and {cmd:usepackage} first saves a dated copy of the earlier file and names it in
the output.  A download that fails leaves the earlier file as it was.  When two
requested files have the same name in different folders of the repository, only the
first is fetched, and the other is listed in {cmd:r(datafailed)}.

{p 4 4 2}
{cmd:usepackage} also handles branches and large files, which a hand-written
{helpb copy} does not.

{p 4 4 2}
{bf:Branch guessing.} Older repositories are on {cmd:master}, newer ones on
{cmd:main}; {cmd:usepackage} finds the one that exists.

{p 4 4 2}
{bf:Git LFS.} A repository that tracks large files with Git LFS serves a
130-byte {it:text pointer} from the raw endpoint instead of the data, so a plain
{cmd:copy} appears to succeed and leaves you with a file Stata cannot read
({cmd:not Stata format}, {cmd:r(610)}). {cmd:usepackage} detects the pointer,
re-fetches the file from GitHub's media endpoint, and reports that it did so.


{marker require}{title:Pairing with require (version pinning)}

{p 4 4 2}
{cmd:usepackage} checks whether a package is installed and, if not, where to get it.  It
does {bf:not} check versions. If you need that (and for reproducible
research you do), pair it with {bf:require} by Sergio Correia and
Matthew P. Seay ({it:Stata Journal} 24(4):599-613, 2024;
{stata "net describe pr0081, from(https://www.stata-journal.com/software/sj24-4)":pr0081},
also {stata "ssc describe require":on SSC}).

{p 4 4 2}
Use them together, {cmd:usepackage} first:

{p 8 8 2}{cmd:. usepackage estout coefplot reghdfe ftools, noconfirm}{p_end}
{p 8 8 2}{cmd:. require reghdfe >= 6.0.0, install}{p_end}
{p 8 8 2}{cmd:. require ftools  >= 2.49.0, install}{p_end}

{p 4 4 2}
{cmd:usepackage} gets the packages there whatever they happen to be called and
wherever they are hosted; {cmd:require} then checks that the versions are the ones your
results were produced under. Newer releases of estimation
commands can change point estimates or standard errors, so an installed package
may not be the version that produced your results.

{p 4 4 2}
Use {cmd:require}'s requirements-file form when a project has several do-files:

{p 8 8 2}{cmd:. require using "requirements.txt", install}{p_end}

{p 4 4 2}
and generate that file from what you currently have with
{cmd:require, list save}. Reach for {cmd:usepackage} first when you do not yet
know what is missing or where it comes from, and for {cmd:require} to keep a
known-good set steady afterwards.

{p 4 4 2}
Division of labour, briefly:

{synoptset 30 tabbed}{...}
{synopt :{bf:usepackage}}discovery: SSC, SJ/STB catalogue, GitHub; command-to-package
resolution; ancillary files; data{p_end}
{synopt :{bf:require}}enforcement: minimum or exact versions, semantic-version
parsing, requirements files, required Stata version{p_end}

{p 4 4 2}
{bf:github} by E. F. Haghish ({it:Stata Journal} 20(4):931-951, 2020) is
a third command. It manages packages that are hosted on GitHub
(release tags, author-declared dependency chains, update checks, {cmd:uninstall},
building packages). It works entirely through the GitHub API, including the
code-search endpoint, so it is rate-limited in a way {cmd:usepackage}'s
raw-endpoint probing is not. Prefer {cmd:github} when you want a tagged release
or an author's declared dependencies; prefer {cmd:usepackage} for one mixed list
across SSC, the Journal, and GitHub, or when you need data.


{marker remarks}{title:Remarks}

{p 4 4 2}
{bf:A personal copy can mask a package.} An {cmd:.ado} in your PERSONAL
directory takes precedence over anything {cmd:net install} writes to PLUS, so you
can install a package and still run the old code. When the name you ask for
already resolves to a PERSONAL copy, {cmd:usepackage} says so and installs
nothing. With {opt update} or {cmd:github()} it installs the package and then
prints the same note.

{p 4 4 2}
{bf:What a search writes to a log.} Finding non-SSC packages means calling
{helpb net_search:net search}, which writes its raw catalogue to any
open log even when run quietly. {cmd:usepackage} pauses every open log for the
length of the search and resumes it afterwards, so your log files stay clean.
The one place it cannot do that is the log of a batch run
({cmd:stata -b do ...}), which is the Results window itself; expect the raw
catalogue lines there.

{p 4 4 2}
{bf:usepackage only saves typing for more than one package.} For a single known
package, {cmd:ssc install} is shorter.


{marker examples}{title:Examples}

{pstd}{bf:Setup}{p_end}
{phang2}{cmd:. cap ado uninstall statplot}{p_end}
{phang2}{cmd:. cap ssc install usepackage}{p_end}

{pstd}{bf:A list of packages}{p_end}
{phang2}{cmd:. usepackage estout coefplot fre statplot}{p_end}

{pstd}{bf:Check first, install nothing}{p_end}
{phang2}{cmd:. usepackage estout coefplot fre statplot, dryrun}{p_end}

{pstd}{bf:Update packages you already have}{p_end}
{phang2}{cmd:. usepackage estout fre, update}{p_end}

{pstd}{bf:A command that is part of a differently named package}{p_end}
{phang2}{cmd:. usepackage dropmiss}{p_end}
{phang2}{it:reports that dm89_2 contains dropmiss and asks before installing}{p_end}
{phang2}{cmd:. usepackage dropmiss, noconfirm}{p_end}
{phang2}{it:accepts that inferred match without asking}{p_end}

{pstd}{bf:A misspelling, with nearest}{p_end}
{phang2}{cmd:. usepackage statplo, nearest}{p_end}

{pstd}{bf:Skip the example datasets of a package}{p_end}
{phang2}{cmd:. usepackage flowbca, noconfirm noancillary}{p_end}

{pstd}{bf:Install from a known source, no searching}{p_end}
{phang2}{cmd:. usepackage dm89_2, from("http://www.stata-journal.com/software/sj15-4")}{p_end}

{pstd}{bf:A package on GitHub}{p_end}
{phang2}{cmd:. usepackage applyvarlabels, github("ericabooth/applyvarlabels-stata-public")}{p_end}
{phang2}{it:probes the layout, installs, and fetches the 2 ancillary example files}{p_end}

{phang2}{cmd:. usepackage sparkta2, github("ericabooth/sparkta2-stata-public")}{p_end}
{phang2}{it:its D3 and TopoJSON assets are ancillary, so they come too}{p_end}

{pstd}{bf:Search a whole GitHub account instead of naming the repository}{p_end}
{phang2}{cmd:. usepackage editanything, github("ericabooth")}{p_end}
{phang2}{it:lists the account's repos, narrows by name, installs from the one that contains it}{p_end}

{pstd}{bf:Which Stata packages does an account contain?}{p_end}
{phang2}{cmd:. usepackage, github("ericabooth")}{p_end}
{phang2}{cmd:. usepackage *, github("ericabooth")}{p_end}

{pstd}{bf:A pasted repository URL, in any of its usual shapes}{p_end}
{phang2}{cmd:. usepackage editanything, github("https://github.com/ericabooth/EditAnything-stata-public")}{p_end}
{phang2}{cmd:. usepackage editanything, github("https://github.com/ericabooth/EditAnything-stata-public/tree/main")}{p_end}

{pstd}{bf:Set your own accounts once, then forget about GitHub}{p_end}
{phang2}{cmd:. global usepackage_github "ericabooth yourorg"}    // in profile.do{p_end}
{phang2}{cmd:. usepackage mytool}{p_end}
{phang2}{it:a name on neither SSC nor the catalogue is looked for in those accounts}{p_end}

{pstd}{bf:One list spanning SSC, the Stata Journal, and your own repositories}{p_end}
{phang2}{cmd:. usepackage fre dropmiss editanything sparkta2, noconfirm}{p_end}

{pstd}{bf:Install, then pin the versions with require}{p_end}
{phang2}{cmd:. usepackage estout coefplot reghdfe ftools, noconfirm}{p_end}
{phang2}{cmd:. require reghdfe >= 6.0.0, install}{p_end}
{phang2}{it:see} {help usepackage##require:Pairing with require}{p_end}

{pstd}{bf:One data file from GitHub, loaded}{p_end}
{phang2}{cmd:. usepackage, data("datasets/gdp") files("data/gdp.csv") useit}{p_end}
{phang2}{cmd:. list in 1/5}{p_end}

{pstd}{bf:A Stata dataset stored under Git LFS}{p_end}
{phang2}{cmd:. usepackage, data("scunning1975/mixtape") files("nsw_mixtape.dta") useit clear}{p_end}
{phang2}{it:the raw endpoint serves an LFS pointer; usepackage re-fetches the real file}{p_end}

{pstd}{bf:A repository still on master}{p_end}
{phang2}{cmd:. usepackage, data("fivethirtyeight/data") files("airline-safety/airline-safety.csv") useit clear}{p_end}

{pstd}{bf:Several data files into a subdirectory (created if it does not exist)}{p_end}
{phang2}{cmd:. usepackage, data("scunning1975/mixtape") files("nsw_mixtape.dta cps_mixtape.dta") into("data")}{p_end}

{pstd}{bf:See what data a repository contains before taking any}{p_end}
{phang2}{cmd:. usepackage, data("datasets/population") dryrun}{p_end}

{pstd}{bf:Packages and data in one call}{p_end}
{phang2}{cmd:. usepackage estout coefplot, data("datasets/gdp") files("data/gdp.csv")}{p_end}

{pstd}{bf:Audit a do-file before sending it out}{p_end}
{phang2}{cmd:. usepackage, scan("analysis.do")}{p_end}
{phang2}{it:lists the commands a collaborator would be missing}{p_end}

{pstd}{bf:What a shared do-file might open with}{p_end}
{phang2}{cmd:. usepackage estout coefplot fre reghdfe, noconfirm}{p_end}


{marker results}{title:Stored results}

{pstd}{cmd:usepackage} stores the following in {cmd:r()}:

{synoptset 20 tabbed}{...}
{p2col 5 20 24 2: Scalars}{p_end}
{synopt:{cmd:r(nreq)}}packages requested{p_end}
{synopt:{cmd:r(nok)}}packages installed (with {cmd:dryrun}: packages that would be installed){p_end}
{synopt:{cmd:r(nskip)}}packages already present{p_end}
{synopt:{cmd:r(ndefer)}}inferred matches left awaiting confirmation (with {cmd:dryrun}: that would be){p_end}
{synopt:{cmd:r(nfail)}}packages not resolved plus data files not fetched{p_end}
{synopt:{cmd:r(ndreq)}}data files requested with {cmd:data()}{p_end}
{synopt:{cmd:r(ndok)}}data files fetched{p_end}
{synopt:{cmd:r(ndfail)}}data files not fetched{p_end}

{p2col 5 20 24 2: Macros}{p_end}
{synopt:{cmd:r(unresolved)}}package names that could not be found{p_end}
{synopt:{cmd:r(deferred)}}names whose match needs confirming{p_end}
{synopt:{cmd:r(datafiles)}}data files fetched{p_end}
{synopt:{cmd:r(datafailed)}}data files that could not be fetched{p_end}
{synopt:{cmd:r(missing)}}with {cmd:scan()}, commands that did not resolve{p_end}

{pstd}The lists are space-separated with no leading or trailing blank. Every
route ({it:packages}, {cmd:github()}, {cmd:data()}) stores these
results, so the guard below works after any of them. A failed {cmd:github()}
install or data file adds to {cmd:r(nfail)}; the command itself still returns 0.
A {cmd:data()} repository that cannot be reached stops with error 601.

{pstd}So a do-file can stop rather than fail obscurely later:

{phang2}{cmd:. usepackage estout coefplot reghdfe, noconfirm}{p_end}
{phang2}{cmd:. if r(nfail) > 0 {c -(}}{p_end}
{phang2}{cmd:.     di as error "missing: `r(unresolved)'"}{p_end}
{phang2}{cmd:.     exit 601}{p_end}
{phang2}{cmd:. {c )-}}{p_end}


{marker author}{title:Author}

{p 4 4 2}Eric A. Booth, Sr Researcher, Texas 2036{break}
{browse "mailto:eric.a.booth@gmail.com":eric.a.booth@gmail.com}{break}
{browse "https://github.com/ericabooth/usepackage-stata-public":github.com/ericabooth/usepackage-stata-public}

{p 4 4 2}
Version 1.0.0 (2011) was written at the Public Policy Research Institute, Texas
A&M University.


{title:Also see}

{p 4 8 2}
Help: {manhelp net R:net}, {manhelp ssc R:ssc},
{helpb search}, {helpb findit}, {helpb adoupdate}
{p_end}

{p 4 8 2}
Related community commands: {helpb require} (Correia and Seay, {it:SJ} 24(4)) for
version pinning (see {help usepackage##require:Pairing with require});
{helpb github} (Haghish, {it:SJ} 20(4)) for GitHub release tags and
author-declared dependencies.
{p_end}
