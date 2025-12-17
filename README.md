# About this Project
This project deploys a static Front end React app using Terraform. It creates s3 resources and policies.

## Getting Started with Project

Change directory to root of terraform and run
``` bash
terraform init
terraform plan
terrform apply
```

### `npm start`

Runs the app in the development mode.\
Open [http://localhost:3000](http://localhost:3000) to view it in your browser.

The page will reload when you make changes.\
You may also see any lint errors in the console.

### `npm test`

Launches the test runner in the interactive watch mode.\
See the section about [running tests](https://facebook.github.io/create-react-app/docs/running-tests) for more information.

### `npm run build`

Builds the app for production to the `build` folder.\
It correctly bundles React in production mode and optimizes the build for the best performance.

The build is minified and the filenames include the hashes.\
Your app is ready to be deployed!

### Uploading build folder to S3
After the build folder is created upload the objects to AWS S3 using this command *replace bucket name with the name of your bucket

``` bash
aws s3 sync build/ s3://your-bucket --delete
```

### View app and destroy
The output of the site url is printed as an output.

To destroy he bucket need to be emptied first, then destroyed. 

``` bash
aws s3 rm s3://your-bucket --recursive
terraform destroy
```
