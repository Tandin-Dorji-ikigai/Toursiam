function Repair-Mojibake([string]$text) {
    for ($i = 0; $i -lt 4; $i++) {
        $decoded = [System.Text.Encoding]::UTF8.GetString(
            [System.Text.Encoding]::GetEncoding(1252).GetBytes($text)
        )
        if ($decoded -eq $text) {
            break
        }
        $text = $decoded
    }
    return $text
}

$repoRoot = Split-Path -Parent $PSScriptRoot

foreach ($file in @('tour-packages.html', 'tour-details.html')) {
    $path = Join-Path $repoRoot $file
    $text = [System.IO.File]::ReadAllText($path)
    $fixed = Repair-Mojibake $text
    [System.IO.File]::WriteAllText($path, $fixed, [System.Text.UTF8Encoding]::new($false))
}

$bookingPath = Join-Path $repoRoot 'booking.html'
$booking = [System.IO.File]::ReadAllText($bookingPath)

$old = @"
            bookingForm.style.display = 'none';
            document.getElementById('formSuccess').classList.add('show');

            console.log('Form submitted:', {
                package: selectedPackage.value,
                firstName: document.querySelector('input[name="firstName"]').value,
                lastName: document.querySelector('input[name="lastName"]').value,
                email: document.querySelector('input[name="email"]').value,
                phone: document.querySelector('input[name="phone"]').value,
                travelMonth: travelMonth.value,
                travelers: travelers.value,
                message: document.querySelector('textarea[name="message"]').value
            });
"@

$new = @"
            const inquiryData = {
                package: selectedPackage.value,
                firstName: document.querySelector('input[name="firstName"]').value,
                lastName: document.querySelector('input[name="lastName"]').value,
                email: document.querySelector('input[name="email"]').value,
                phone: document.querySelector('input[name="phone"]').value,
                travelMonth: travelMonth.value,
                travelers: travelers.value,
                message: document.querySelector('textarea[name="message"]').value
            };

            const emailSubject = encodeURIComponent(`Bhutan Trip Inquiry - ${inquiryData.package}`);
            const emailBody = encodeURIComponent([
                `Package: ${inquiryData.package}`,
                `Name: ${inquiryData.firstName} ${inquiryData.lastName}`,
                `Email: ${inquiryData.email}`,
                `Phone: ${inquiryData.phone || 'Not provided'}`,
                `Preferred travel month: ${inquiryData.travelMonth}`,
                `Travelers: ${inquiryData.travelers}`,
                '',
                'Message:',
                inquiryData.message || 'No additional notes.'
            ].join('\n'));

            const mailtoUrl = `mailto:twangchuk630@gmail.com?subject=${emailSubject}&body=${emailBody}`;
            const successPanel = document.getElementById('formSuccess');
            const successText = successPanel.querySelector('p');
            if (successText) {
                successText.textContent = 'Your email app should open with this inquiry draft. If it does not, email twangchuk630@gmail.com or call +975 17986791.';
            }

            bookingForm.style.display = 'none';
            successPanel.classList.add('show');
            window.location.href = mailtoUrl;
"@

$booking = $booking.Replace($old, $new)
[System.IO.File]::WriteAllText($bookingPath, $booking, [System.Text.UTF8Encoding]::new($false))
