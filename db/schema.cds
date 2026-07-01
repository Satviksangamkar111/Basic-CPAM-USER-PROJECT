namespace user.capture;

using { cuid } from '@sap/cds/common';

entity Users : cuid {
  firstName : String(50);
  lastName  : String(50);
  email     : String(100);
  phone     : String(20);
}
