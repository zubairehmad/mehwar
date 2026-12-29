# mehwar

**Mehwar** is a locally hosted personal AI environment which revolves around a persistent personal AI companion named **Mehr**, which help users in everyday tasks. Users can create additional specialized companions which help with specialized tasks.

**NOTE:** This is a planned and under-development project. Not a finalized project.

### Companions

Companions are basically persistent personalities that remember the conversations with the user and develop memories as user interacts with them. They have tool capabilities to assist the user beyond simple chat interface. 

Companions are not dependent on underlying model, users can freely chose any model they want. Their memory persistence is independent of the LLM they are using.

### Name Meaning

- **Mehwar** is an Arabic origin word used widely in Urdu. It means `axis`, `pivot` or `center`.

- **Mehr** is a Persian word that is also used widely in Urdu literature. In Urdu literature, it is synonymous with warmth, affection and love (though it also means sun).

### Motivation

To learn new things and understand how AI systems can maintain persistent personalities and memories, and how models can be used to invoke tools and perform actions.

**This project is aimed specifically at learning, and is not a unique idea on its own. Similar projects with much more functionalities already exist on github.**

## Infrastructure (Planned)

### Frontend

The flutter framework will be used to create polished UI.

### Backend

A locally hosted Python server using `FastAPI`, which uses `Ollama` for model inference, and handles companion management, memory persistent, tool execution and other backend responsibilities.


### Target Platforms 

- Linux
- ~~Windows~~

**NOTE:** Development is currently being done in a Linux environment. However, since the technologies used are cross-platform, the application should be portable to other platforms. Official support for additional platforms (with testing) will be added later.
