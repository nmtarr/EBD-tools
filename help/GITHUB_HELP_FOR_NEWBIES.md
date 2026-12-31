# Git functions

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


## Resources

- Helpful website: [Oh Sh!t, Git!] (https://ohshitgit.com)

## Clone the main repo
This makes a local copy to work from

```
git clone https://github.com/nmtarr/NCBA.git
```

## Create a feature branch, get on it

```
git checkout -b your-feature master
```

## Add your changes

```
git add .
```

## Commit changes

```
git commit -m "Include a short message here"
```

## Push branch to main repo

```
git push -u origin your-feature
```

## Pull down someone else's feature branch (for review)

```
git fetch origin their-feature
git checkout origin their-feature
```

## Pull updated master branch

```
git pull origin master
```

# Other Functions

## Update branch from master

```
get checkout your-feature
git merge master
```
