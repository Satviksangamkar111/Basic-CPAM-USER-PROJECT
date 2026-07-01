using { user.capture as my } from '../db/schema';

service UserService @(path: '/user') {

  entity Users as projection on my.Users;

}

annotate UserService.Users with @(
  UI.LineItem : [
    { Value: firstName },
    { Value: lastName },
    { Value: email },
    { Value: phone }
  ]
);
