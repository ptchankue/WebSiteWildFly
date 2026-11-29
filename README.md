# Website using wildfly to run


`mvn clean package`

`mvn wildfly:run`

`http://localhost:8080/WebSite/`

![Screenshot of the home page](screens/home-page.png)

`./add-user.sh -u admin -p 'YourStrongPassword1!'`

`./target/server/bin/add-user.sh -u admin -p 'YourStrongPassword1!'`

## Run with Docker

```
docker compose up --build
```

Then open `http://localhost:8080/` (the WAR is deployed as `ROOT.war`, so there's no `/WebSite` prefix).

Without Compose:

```
docker build -t website-wildfly .
docker run --rm -p 8080:8080 website-wildfly
```
