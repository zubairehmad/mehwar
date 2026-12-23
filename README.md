# mehwar

Mehwar is a locally hosted AI platform with the specific aim of managing locally installed models through ollama, building agents and orchestrating task execution directly on the computer.

### Name Meaning

`Mehwar` is an Arabic origin word used widely in Urdu. It means `axis`, `pivot` or `center`.

### Motivation

Mainly to learn how AI systems can be built and locally hosted.
And obiviously freedom, privacy, and free usage are also my major motivations as well.

## Infrastructure (Planned)

### Frontend

The flutter framework will be used to create polished UI.

### Backend

A locally hosted python server using `FastApi` thats uses `Ollama` for LLM management and discovery.


### Target Platforms 

- Linux
- ~~Windows~~

**NOTE:** I am developing on linux enviroment, however since technologies used are cross-platform hence it should be easily compilable for any platform. I will explicity suport it afterwards.

## Development Phases / Direction / Goals

### Phase 1. Backend + Model Management:

Build a Python server that communicates with Ollama and exposes an API to Flutter.

**Backend:**
- FastAPI server.
- Ollama connectivity.
- List installed models.
- Pull/download models.
- Delete installed models.
- Retrieve model details.
- Monitor download progress (optional).

**Flutter:**
- Dashboard.
- Installed models screen.
- Model deatils.
- Download progress (optional).

### Phase 2. Chat Interface & Conversation Management

Allow users to actually chat with the locally installed models through Flutter UI.

- Start conversations.
- Stream generated responses.
- Resume previous conversations.
- Delete conversations.
- Preserve conversation history.
- Store separate conversation contexts.
- Configure generation parameters.

### Phase 3. Tool Calling

- Tool registry.
- Tool schemas.
- Tool execution engine.
- Tool execution history.
- Permission checks.

### Phase 4. Agent Building & Management

- Create and configure agents.
- Assign models.
- Assign tools.
- Configure system prompts.
- Configure autonomy and permissions.

### Phase 5. Advanced Operations

- Persistent task execution.
- Task recovery.
- Agent coordination.
- Scheduling and concurrency.


### Completed development (Checkpoints)

- [ ] **Phase 1 : Backend + Model Management**
- [ ] **Phase 2 : Chat Interface & Conversation Management**
- [ ] **Phase 3 : Tool Calling**
- [ ] **Phase 4 : Agent Building & Management**
- [ ] **Phase 5 : Advanced Operations**