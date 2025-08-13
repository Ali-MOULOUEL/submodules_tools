# ToolBox

## [Select Git Submodules](./git-sf)

Add selection tests to `git submodule foreach` command.

```shell
$ git sf -h
NAME
        git sf - adds selection tests to git submodule foreach command

DESCRIPTION
        git submodule --quiet foreach "$recursive" "($foreach_test) || ($foreach_command)"

        This script will help you writting the $foreach_test variable.
        The default $foreach_command is a basic git log -n1 --pretty=oneline.
        The option --info will give a more interesting $foreach_command.
        To only print the git command use the --build_cmd_only option.

SEE
        https://git-scm.com/docs/git-submodule#Documentation/git-submodule.txt-foreach--recursiveltcommandgt

EXAMPLES
        git submodule foreach git checkout master
          => command which might fail
        git sf -l master git checkout master
            OPTIONS FOR SELECTION : -l master
            CMD : git checkout master
          => command which will always succeed

SYNOPSIS
        git sf <OPTIONS> <OPTIONS FOR SELECTION> [CMD]

OPTIONS
        -h, --help
                display this help
        -i, --info
                run a default info command to display the path, the remote, the remote parent and last commit of the selected submodules
        -v, --verbose
                display and run the git submodule foreach command built
        -b, --build_cmd_only
                only display the git command without running it

OPTIONS FOR SELECTION
        -a, --recursive
                the same option as the git submodule foreach --recursive option
        -e, --email
                selection based on last commiter email
        -E, --no_email
                the opposite of -e
        -n, --name
                selection based on last commiter name
        -N, --no_name
                the opposite of -n
        -m, --message
                selection based on last commit message
        -M, --no_message
                the opposite of -m
        -p, --path
                selection based on repositories name
        -P, --no_path
                the opposite of -p
        -f, --file
                selection based on repositories containing a specific file
        -F, --no_file
                the opposite of -f
        -d, --dir
                selection based on repositories containing a specific directory
        -D, --no_dir
                the opposite of -d
        -s, --staged
                selection based on repositories containing staged files
        -S, --no_staged
                the opposite of -s
        -c, --current_branch
                selection based on repositories beeing on a specific branch
        -C, --no_current_branch
                the opposite of -c
        -l, --local_branch
                selection based on repositories containing a specific local branch (even if not beeing the current branch)
        -L, --no_local_branch
                the opposite of -l
        -r, --remote_branch
                selection based on repositories with a specific remote branch
        -R, --no_remote_branch
                the opposite of -r
```

## [Get Software Component Release tag](./get_release_tag.sh)

Retrieve the RELEASE tag.

```shell
$ git sf -p '^adas' -P '_db$' 'printf "$displaypath: "; get_release_tag.sh || true'
adas/project_acc: SWEET500_ACC-ALSW6_02.0.0
adas/project_aeb: SWEET500_AEB-ALSW6_02.0.0
adas/project_brake_sm: SWEET500_EMERGENCYBRAKESM_ALSW6_23.39.4
adas/project_ego_data: SWEET500_EGODATA_ALSW6BETA_2341.4
adas/project_hmi_manager: SWEET500_HMIMNGR_ALSW6-23.42.3
adas/project_isa: Expecting merge commit message: "Merge tag 'XXX' into YYY"
adas/project_ls: Merge commit not found
adas/project_motion_ctrl: Merge commit not found
adas/project_path_planner: SWEET500_PP_ALSW6BETA-2342.1
adas/project_su: SWEET500_SU_ALSW6_beta_2341.5
adas/project_torque_sm: SWEET500_PWTTORQSM_ALSW6_23.39.4
adas/project_traj_ctrl: SWEET500_TRAJ_ALSW6BETA_2341.5
adas/project_world_model: Merge commit not found
```
