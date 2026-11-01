# SeiKo pipeline

This pipeline was used to build the SeiKo corpus.

If you elicited new data and want to compile and process them the same
way (to maybe even integrate them), start with your EXMARaLDA transcripts
in `data/original`. 

If you extended or are planning to extend the existing SeiKo files with
additional annotations, start with the data in `data/4/SeiKo`.

## Requirements

You need to install [Treetagger](https://www.cis.uni-muenchen.de/~schmid/tools/TreeTagger/).
Furthermore use `install_annatto` to add [Annatto](https://github.com/annatto)
to the project and convert your data. For this to succeed, `cargo` needs
to be installed on your system. We recommend [rustup](https://rustup.rs/).

**NOTE** that this pipeline has only been used and tested with Ubuntu Linux.

## A brief description of the workflow steps

### Step 0: Prior checks

This script (Python 3 and only builtin packages required) checks the
data in `data/original` for basic requirements to be processed along
the pipeline.

### Step 1: Create token tier

This creates a basic annotation tier from the transcripts and stores
them in `data/1/SeiKo`.

### Step 2: Reformat data for tagging

For automatically tagging the data using Treetagger, the data in 
`data/1/SeiKo` have to be reformatted using a compatible format, which
is stored in `data/2/SeiKo`.

### Step 3: POS-Tagging and lemmatization

To run this download [Treetagger](https://www.cis.uni-muenchen.de/~schmid/tools/TreeTagger/)
and store it in `tools/treetagger`. You need two parameter files, the
regular German parameter file and the one for spoken German (STTS 2.0).
You can inspect script 3 for more details. The parameter files
`german.par` and `german-spoken-stts2.par` need to be placed in
Treetagger's lib directory. Feel free to use a different tagger and adapt
the scripts accordingly.

The tagged output is stored in `data/3/SeiKo-pos` and
`data/3/SeiKo-lemma`.

### Step 4: Merge tagged data into EXMARaLDA files

The output of step 3 is merged with the EXMARaLDA files from step 1's
output, such that the files contain part of speech tags and a
lemmatization tier. 

The output is stored in `data/4/SeiKo`.

### Step 5: Create a searchable version to be used in ANNIS

This uses `annatto` to convert the EXMARaLDA data in `data/4/SeiKo` to
graphml. As of Annatto `v0.61.0` linked audio files should automatically
be linked in the file and copied accordingly, such that audio is playable
in [ANNIS](https://corpus-tools.org/annis). If you do not wish for this to be the case unlink the audio
files or make them unretrievable by moving them somewhere else, which 
will lead to Annatto raising a warning only.

If you have new tiers, you can either add `guess_vis = true` to the export
config section of `exb2annis.toml` or you add the visualization configuration
in the `add_vis` string in line 267. Note that you can still change 
visualizer configs of ANNIS corpora afterwards, even after having imported
the corpus to ANNIS. See more about that in the [documentation](https://korpling.github.io/ANNIS/4/user-guide/import-and-config/visualizations.html).

The workflow `exb2annis.toml` contains some layer checks from lines 154 to 236.
If those bother you, delete them or comment them out of the workflow using `#`.
