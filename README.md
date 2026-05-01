# Dive: A Tool for Exploring Each Layer in a Docker Image

## 1. What is this tool?
Dive is a terminal-based utility designed to analyze and explore Docker image layers. It helps developers discover ways to shrink the size of their Docker/OCI images by identifying wasted space and displaying image contents layer by layer.

## 2. Prerequisites
- Operating System: Linux, macOS, or Windows
- Software: Docker Desktop or Docker Engine installed and running.

## 3. Installation
Since we want to keep our system clean, we don't even need to install Dive locally! We will run it directly as a Docker container. No installation is required other than having Docker itself.

*(Alternative for macOS via Homebrew: `brew install dive`)*

## 4. Running the example
First, build the two provided Dockerfiles (one unoptimized, one optimized) to see the difference:

`docker build -t dive-demo-bad -f bad.Dockerfile .`

`docker build -t dive-demo-good -f good.Dockerfile .`

Now, analyze the bad image using the Dive container:

`docker run --rm -it -v /var/run/docker.sock:/var/run/docker.sock wagoodman/dive:latest dive-demo-bad`

*(Press Ctrl+C to exit Dive. Try the same command with dive-demo-good to see the improvements!)*

## 5. Expected output
When you run the dive command, an interactive terminal UI will appear. 
- On the **left pane**, you will see each layer of the Docker image and its size.
- On the **right pane**, you will see the file tree of the image, showing exactly which files were added, modified, or deleted in the selected layer.
- At the **bottom left**, you will see the "Image Details" including Total Image size and "Potential wasted space". The bad image will show significant wasted space, while the good image will be much smaller with zero wasted space.

## 6. AI usage disclosure
Gemini was used to brainstorm the comparative Dockerfile examples, draft the presentation structure, and format this README file according to the assignment requirements. All generated content was reviewed, tested, and executed locally before submission.
