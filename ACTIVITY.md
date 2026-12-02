# CS3704 LLM Lab: Build Your Own Study Agent

**Graded, in-class, pairs. 25 minutes. Due 10:45 on Canvas.**

## Setup
Open your Codespaces environment (see the setup handout). Verify:

    ollama list                          # should show qwen3:0.6b
    ollama run qwen3:0.6b "Say hi in 5 words."

## Checkpoints

### 1. Baseline (3 min)
Ask the base model something only this course would answer well:

    ollama run qwen3:0.6b "I'm joining a team building a campus bus-tracking app
    with fuzzy requirements and a 3-month deadline. Which process model should
    we use and why?"

Write down the answer. This is your "before" snapshot.

### 2. Customize with a Modelfile (8 min)
A Modelfile is to a model what a Dockerfile is to a container: start `FROM` a base,
add layers, get a new artifact you can version and rebuild. Create a file named
`Modelfile`:

    FROM qwen3:0.6b
    PARAMETER temperature 0.2
    SYSTEM """
    You are a study agent for CS3704 (Intermediate Software Design and
    Engineering). Answer using the course notes below. Prefer answers that name
    the trade-offs (for example, process model choice depends on requirements
    stability, team size, and deadline). If the notes do not cover it, say so.

    COURSE NOTES:
    <paste one paragraph from resources/FinalStudyGuide.md here>
    """

### 3. Build and compare (4 min)

    ollama create studyagent -f Modelfile
    ollama run studyagent "I'm joining a team building a campus bus-tracking app
    with fuzzy requirements and a 3-month deadline. Which process model should
    we use and why?"

How is the answer different from your baseline? What is still wrong?

### 4. Iterate (7 min)
- Paste in a second study-guide section and rebuild (same `ollama create` command —
  it overwrites).
- Try `temperature 0.0` vs `temperature 1.5`; ask the same question three times.
- Try to break another pair's agent with a question the notes do not cover. Post the
  question and the result in the class Mattermost channel.

## Submission (one per pair, Canvas, due 10:45)
1. Your `Modelfile` (pasted text)
2. The baseline answer vs. the `studyagent` answer to the same question
3. Both students' names

## What to notice (the software engineering part)
- `temperature` is non-determinism: same input, different outputs. What does that do
  to testing? (Think about the test oracle problem from the HW4 reading.)
- The Modelfile is code: version it, review it, rebuild it deterministically.
- "It depends" answers are the point — choosing a process model is a trade-off
  exercise, which is exactly what the final exam asks you to do.
- How would you evaluate a study agent before trusting it? A benchmark? Your own suite
  of questions with known answers?
