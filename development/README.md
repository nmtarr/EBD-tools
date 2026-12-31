# Notes on Development Folder

Scott Anderson
Nate Tarr
Elsa Chen

# Git workflow

Development of the "development" folder requires us to keep better branch organization. RMarkdown development will be in the "species-stats" branch. When a change is made, the branch should be merged with the "develop" branch. Once it is up-to-date and functioning, the "develop" branch can be merged with the master.

master -- develop -- species-stats

"species-stats": Development of Rmarkdown scripts and updating the ncba_functions. These edits should be merged with the develop branch. Workflow:

    git pull origin develop
    git checkout species-stats
    git merge develop
    # do editing
    git add .
    git commit -m "making changes to species-stats"
    git checkout develop
    git merge species-stats
