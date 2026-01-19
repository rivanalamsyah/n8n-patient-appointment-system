const axios = require('axios');

const testConfig = {
    n8nUrl: 'http://localhost:5678',
    testPatient: {
        patient_id: 'TEST001',
        patient_name: 'John Doe',
        patient_phone: '+6281234567890',
        patient_email: 'test@example.com',
        appointment_date: new Date(Date.now() + 86400000).toISOString().split('T')[0], // Tomorrow
        appointment_time: '14:30',
        doctor_name: 'Dr. Smith',
        clinic_name: 'Test Clinic'
    }
};

async function runTests() {
    console.log('Starting n8n Workflow Tests...\n');

    // Test 1: Webhook endpoint
    console.log('Test 1: Testing webhook endpoints...');
    try {
        const webhookRes = await axios.get(`${testConfig.n8nUrl}/webhook-test`);
        console.log(`✓ Webhook accessible: ${webhookRes.status}`);
    } catch (error) {
        console.log(`✗ Webhook error: ${error.message}`);
    }

    // Test 2: Trigger manual execution
    console.log('\nTest 2: Testing manual trigger...');
    try {
        const triggerRes = await axios.post(`${testConfig.n8nUrl}/rest/workflows/run`, {
            workflowId: 'main-reminder-system'
        });
        console.log(`✓ Trigger successful: ${triggerRes.data.executionId}`);
    } catch (error) {
        console.log(`✗ Trigger error: ${error.message}`);
    }

    // Test 3: Database connection
    console.log('\nTest 3: Testing database connection...');
    try {
        const dbRes = await axios.post(`${testConfig.n8nUrl}/rest/db-test`);
        console.log(`✓ Database connected: ${dbRes.data.status}`);
    } catch (error) {
        console.log(`✗ Database error: ${error.message}`);
    }

    // Test 4: SMS gateway
    console.log('\nTest 4: Testing SMS gateway...');
    try {
        const smsRes = await axios.post(`${testConfig.n8nUrl}/rest/test-sms`, {
            phone: testConfig.testPatient.patient_phone,
            message: 'Test SMS from n8n system'
        });
        console.log(`✓ SMS test sent: ${smsRes.data.messageId}`);
    } catch (error) {
        console.log(`✗ SMS error: ${error.message}`);
    }

    // Test 5: WhatsApp integration
    console.log('\nTest 5: Testing WhatsApp integration...');
    try {
        const waRes = await axios.post(`${testConfig.n8nUrl}/rest/test-whatsapp`, {
            phone: testConfig.testPatient.patient_phone
        });
        console.log(`✓ WhatsApp test sent: ${waRes.data.status}`);
    } catch (error) {
        console.log(`✗ WhatsApp error: ${error.message}`);
    }

    console.log('\n=== Test Summary ===');
    console.log('All integration tests completed.');
    console.log('Please check n8n UI for workflow execution results.');
}

runTests().catch(console.error);