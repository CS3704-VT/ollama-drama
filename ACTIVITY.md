# CS3704 LLM Training Workshop: Build Your Own Final Exam Study Agent

## Setup
1. Go to https://github.com/CS3704-VT/ollama-drama
2. Click the green **<> Code** button → select the Codespaces tab (at the top) → then Create codespace on main
3. Wait for the browser VS Code to start (this will take a while, approximately 3–5 minutes the first time). The terminal should print when ollama is up.
4. Leave this tab open, you will complete the workshop in this browser version of VS Code.

To verify the setup worked, run the following commands:

    ollama list                                 # should show qwen3:0.6b
    ollama run qwen3:0.6b "Say hi in 5 words."  # This command demonstrates how to ask a model a question. You should see the model "thinking" before the response is provided.

## Checkpoints

### 1. Baseline
Ask the base model something only this course would answer well:

    ollama run qwen3:0.6b "I'm joining a team building a campus bus-tracking app. Which SE process model should we use and why?"

Discuss with a partner the validity of the response, and record the output as your baseline.

### 2. Customize with a Modelfile

A **Modelfile** is Ollama's recipe for a custom model, consisting of a small text file you compile into a new model with `ollama create`. The syntax is borrowed from Docker on purpose, meant to reflect a Dockerfile for customizing a Docker container.

| Modelfile line | What it does | Dockerfile analogue |
|---|---|---|
| `FROM qwen3:0.6b` | Base model to build on | `FROM python:3.12` |
| `PARAMETER temperature 0.2` | Inference setting: lower = deterministic, higher = creative | baked-in defaults |
| `SYSTEM """..."""` | System prompt applied to *every* conversation with this model | `ENV` — config baked into the image |

Relevance to software engineering:

- **Config as code.** Your prompt and parameters live in a file you can commit, diff, review, and rebuild without having to retype your configuration into a chat window each session.
- **Reproducibility.** Anyone with this file and the same base model builds the identical agent.
- **Separation of concerns.** The base model (GB of trained weights) stays separate from the customized behavior specification.

Create a file named `Modelfile`:

    FROM qwen3:0.6b
    PARAMETER temperature 0.2
    SYSTEM """
    You are a study agent for CS3704 (Intermediate Software Design and
    Engineering). Answer using the course notes below. Prefer answers that name
    the trade-offs (for example, process model choice depends on requirements
    stability, team size, and deadline). If the notes do not cover it, say so.

    COURSE NOTES:
    <summarize the details on two SE process models discussed in class from the SE Process lecture on 8/27>
    """

### 3. Build and compare

    ollama create studyagent -f Modelfile
    ollama run studyagent "I'm joining a team building a campus bus-tracking app. Which SE process model should we use and why?"

Discuss with a partner and record for submission how this answer is different from your baseline. Is anything still wrong?

### 4. CS3704 Ollama Drama 🦙

For the final activity, you will use what you learned to create a customized study chatbot that incorporates the content from this course (i.e., to help review and prepare for the final exam).

1. With a partner/small group, identify essential topics that should be included in the chatbot’s knowledge base (see the study guide [here](https://github.com/CS3704-VT/Course/blob/main/resources/FinalStudyGuide.md)).
2. Based on your discussion, find the corresponding markdown file for the essential lecture content [here](https://drive.google.com/drive/folders/1-GvaEgLt-5s7aUk5nhSCRUmaibrO5PYR?usp=drive_link).
3. Load the relevant lecture materials into the system and customize the chatbots responses to help users study course concepts.
4. Swap chatbots with another group to take turns interacting with the chatbots, testing various questions based on the lecture materials.
5. _Reflection:_ Discuss the overall performance of the chatbot and identify areas for improvement.

## Submission (on Canvas)
1. Your `Modelfile`
2. The baseline answer vs. the `studyagent` answer to the same question
3. Reflection

