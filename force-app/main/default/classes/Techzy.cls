/**
 * Sample service class related to the Techzy class.
 * Demonstrates a bulk-safe, sharing-aware Apex service that
 * queries Accounts and updates their descriptions.
 */
public with sharing class TechzySampleService {

    private static final Integer MAX_RECORDS = 200;

    public TechzySampleService() {
    }

    /**
     * Returns Accounts in the given industry, ordered by most recently modified.
     * Returns an empty list (never null) when nothing matches.
     */
    public static List<Account> getAccountsByIndustry(String industry) {
        if (String.isBlank(industry)) {
            return new List<Account>();
        }
        return [
            SELECT Id, Name, Industry, AnnualRevenue
            FROM Account
            WHERE Industry = :industry
            ORDER BY LastModifiedDate DESC
            LIMIT :MAX_RECORDS
        ];
    }

    /**
     * Appends a note to the Description of each supplied Account and updates them.
     * Returns the number of records successfully updated.
     */
    public static Integer appendNoteToAccounts(List<Account> accounts, String note) {
        if (accounts == null || accounts.isEmpty() || String.isBlank(note)) {
            return 0;
        }

        List<Account> toUpdate = new List<Account>();
        for (Account acc : accounts) {
            String existing = String.isBlank(acc.Description) ? '' : acc.Description + '\n';
            acc.Description = existing + note;
            toUpdate.add(acc);
        }

        Database.SaveResult[] results = Database.update(toUpdate, false);

        Integer successCount = 0;
        for (Database.SaveResult sr : results) {
            if (sr.isSuccess()) {
                successCount++;
            }
        }
        return successCount;
    }
}
//Techzy Consulting Services :

//Class modified by Qayum

//Class modified by Karishma

//Class modified by Banu

//Class modified by Munaf