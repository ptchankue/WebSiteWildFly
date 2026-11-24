# Website using wildfly to run


`mvn clean package`

`mvn wildfly:run`

`http://localhost:8080/WebSite/`

![Screenshot of the home page](screens/home-page.png)

`./add-user.sh -u admin -p 'YourStrongPassword1!'`

`./target/server/bin/add-user.sh -u admin -p 'YourStrongPassword1!'`