const cds = require('@sap/cds');

module.exports = class UserService extends cds.ApplicationService {
  init() {
    const { Users } = this.entities;

    this.after('CREATE', Users, (user) => {
      console.log(`User captured: ${user.firstName} ${user.lastName} <${user.email}>`);
    });

    return super.init();
  }
};
