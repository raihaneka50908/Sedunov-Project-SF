import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';

import ICON_URL from '@salesforce/schema/Holdings__c.Icon_URL__c';

export default class HoldingsIcon extends LightningElement {
    @api recordId;

    @wire(getRecord, {
        recordId: '$recordId',
        fields: [ICON_URL]
    })
    record;

    get iconUrl() {
        return getFieldValue(this.record?.data, ICON_URL);
    }
}