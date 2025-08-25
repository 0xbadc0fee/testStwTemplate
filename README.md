# STW-Technic Template Repo

This is a starter C/C++ STW Technic project template that uses a **Git pre-push hooks** to enforce consistent code formating with [`clang-format`](https://clang.llvm.org/docs/ClangFormat.html)

> If any staged `.c`, `.cpp`, `.h`, or `,hpp` files are not properly formatted, the push will be rejected. 

> If any staged `.c`, `.cpp`, `.h`, or `,hpp` file failes to pass Clang without warnings or errors, the push will be rejected. 

> If a commit is added without a Jira ticket number, the push will be rejected.

## Requirments

- Check that `clang-format` is installed and available in your system `PATH`

### Install clang-format
#### Linux or WSL
```bash
sudo apt install clang-format 
```

#### Windows
1. Download [`LLVM`](https://github.com/llvm/llvm-project/releases) 
2. Install it and make sure `clan-formate.exe` is added to your system `PATH`

## Install Git Hooks

1. Use ***stw-technic-repo-template*** as a template when creating a new STW Repostiory and clone the new repository locally 

	**OR**

	Create a new respository without the ***stw-technic-repo-template*** and download the contents of the [`git-hooks`](https://drive.google.com/drive/folders/1DZxv1BXlFkQZ7ozIq3pinEfzT-zZvrHw?usp=drive_link) directory to the root folder of your local repository.

2. Navigate to root folder of your repo and run:

	#### WSL/Linux:

	```./scripts/setup-hooks.sh```

	#### Windows: 

	```./scripts/setup-hooks.bat```
