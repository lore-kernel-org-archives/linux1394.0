Subject: Re: Firewire on ARM
References: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
	<0cdfa3d4-8a24-c58e-ecf3-917624d897f4@ladisch.de>
	<3f797117-6ca6-5ec8-f4f9-b99efad089b5@gmail.com>
	<1489253045.1593.2.camel@gmail.com>
	<823f6dc5-292d-3b70-ced6-c0a36195e4e7@ladisch.de>
	<4050380a-73f9-a447-dfa7-2216ff400838@gmail.com>
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Message-ID: <cc3895b0-e80b-0c0b-5ead-f84636d1cac2@gmail.com>
Date: Mon, 13 Mar 2017 16:55:02 +0100
MIME-Version: 1.0
In-Reply-To: <4050380a-73f9-a447-dfa7-2216ff400838@gmail.com>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> So if we stick to MSI (not legacy INTx handling), what do you think, is
> a new MSI generated for step 4:
Sorry, I meant step 3, of course.

>
> 1. MSI for OHCI1394_RQPkt, only this bit is set in the event register
> 2. event = reg_read(ohci, OHCI1394_IntEventClear);
> 3. event for OHCI1394_selfIDComplete is set in the event register
> 4. reg_write(ohci, OHCI1394_IntEventClear,
>          event & ~(OHCI1394_busReset | OHCI1394_postedWriteErr));
> 5. event for OHCI1394_RQPkt is handled
> 6. irq_handler returns

Regards,

Stephan



