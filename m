Subject: Re: Race condition between fw_device_init/fw_device_shutdown
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<5311F319.5000009@hurleysoftware.com> <563B2314.9090901@mail.de>
	<20151105152732.2477bdbf@kant>
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Message-ID: <563B6A40.5090005@gmail.com>
Date: Thu, 5 Nov 2015 15:40:00 +0100
MIME-Version: 1.0
In-Reply-To: <20151105152732.2477bdbf@kant>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan,

> It definitely needs to be revised.  All the reports and patches from Peter
> and Stephan from Q1 2014 are still sitting in my inbox to act upon.  Plus
> I still want to investigate my own vague ideas about reorganizing what the
> roles of card->lock, fw_device_rwsem, and maybe another new mutex should
> be.  I am still in the process of wrestling some of my life back from the
> day job, in order to once again be able to contribute more than small
> trivial things.

how about some input from us? Both Ralf and I have the opinion that a 
"green field" approach for the device handling layer isn't that overly 
complicated.

We have a large test system in place to take over testing. I would 
assume if our large installation base doesn't show any problems, the 
implementation is very solid.

We are happy to contribute code, but all of us should at least have a 
common understanding what we want to achieve and about the basic 
architecture of that stuff.

Regards,

Stephan



