public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct User: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func user(_ userId: String) -> Docusign.Esignature.Path.Account.User { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User {
    public func get(additionalInfo: String? = nil, email: String? = nil, includeLicense: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformation {
        try await self.contract.accounts.users.get(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Request.GetQuery(additionalInfo: additionalInfo, email: email, includeLicense: includeLicense)
        )
    }

    public func update(
        allowAllLanguages: String? = nil,
        activationAccessCode: String? = nil,
        company: String? = nil,
        connectConfigurations: [Docusign.Esignature.ConnectUserObject]? = nil,
        countryCode: String? = nil,
        createdDateTime: String? = nil,
        customSettings: [Docusign.Esignature.NameValue]? = nil,
        defaultAccountId: String? = nil,
        email: String? = nil,
        enableConnectForUser: String? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        firstName: String? = nil,
        forgottenPasswordInfo: Docusign.Esignature.ForgottenPasswordInformation? = nil,
        groupList: [Docusign.Esignature.Group]? = nil,
        hasRemoteNotary: Bool? = nil,
        homeAddress: Docusign.Esignature.AddressInformation? = nil,
        initialsImageUri: String? = nil,
        isAdmin: String? = nil,
        isAlternateAdmin: String? = nil,
        isManagedByScim: String? = nil,
        isMembershipManagedByScim: String? = nil,
        isNarEnabled: String? = nil,
        jobTitle: String? = nil,
        lastLogin: String? = nil,
        lastName: String? = nil,
        licenseStatus: String? = nil,
        licenseType: String? = nil,
        loginStatus: String? = nil,
        middleName: String? = nil,
        password: String? = nil,
        passwordExpiration: String? = nil,
        permissionProfileId: String? = nil,
        permissionProfileName: String? = nil,
        profileImageUri: String? = nil,
        sendActivationEmail: String? = nil,
        sendActivationOnInvalidLogin: String? = nil,
        signatureImageUri: String? = nil,
        subscribe: String? = nil,
        suffixName: String? = nil,
        title: String? = nil,
        uri: String? = nil,
        userAddedToAccountDateTime: String? = nil,
        userId: String? = nil,
        userName: String? = nil,
        userProfileLastModifiedDate: String? = nil,
        userSettings: Docusign.Esignature.Indirect<Docusign.Esignature.UserSettingsInformation>? = nil,
        userStatus: String? = nil,
        userType: String? = nil,
        workAddress: Docusign.Esignature.AddressInformation? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformation {
        try await self.contract.accounts.users.update(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdUserIdQuery(allowAllLanguages: allowAllLanguages),
            DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdUserId(
                activationAccessCode: activationAccessCode,
                company: company,
                connectConfigurations: connectConfigurations,
                countryCode: countryCode,
                createdDateTime: createdDateTime,
                customSettings: customSettings,
                defaultAccountId: defaultAccountId,
                email: email,
                enableConnectForUser: enableConnectForUser,
                errorDetails: errorDetails,
                firstName: firstName,
                forgottenPasswordInfo: forgottenPasswordInfo,
                groupList: groupList,
                hasRemoteNotary: hasRemoteNotary,
                homeAddress: homeAddress,
                initialsImageUri: initialsImageUri,
                isAdmin: isAdmin,
                isAlternateAdmin: isAlternateAdmin,
                isManagedByScim: isManagedByScim,
                isMembershipManagedByScim: isMembershipManagedByScim,
                isNarEnabled: isNarEnabled,
                jobTitle: jobTitle,
                lastLogin: lastLogin,
                lastName: lastName,
                licenseStatus: licenseStatus,
                licenseType: licenseType,
                loginStatus: loginStatus,
                middleName: middleName,
                password: password,
                passwordExpiration: passwordExpiration,
                permissionProfileId: permissionProfileId,
                permissionProfileName: permissionProfileName,
                profileImageUri: profileImageUri,
                sendActivationEmail: sendActivationEmail,
                sendActivationOnInvalidLogin: sendActivationOnInvalidLogin,
                signatureImageUri: signatureImageUri,
                subscribe: subscribe,
                suffixName: suffixName,
                title: title,
                uri: uri,
                userAddedToAccountDateTime: userAddedToAccountDateTime,
                userId: userId,
                userName: userName,
                userProfileLastModifiedDate: userProfileLastModifiedDate,
                userSettings: userSettings,
                userStatus: userStatus,
                userType: userType,
                workAddress: workAddress
            )
        )
    }
}
