From: Philip Willoughby <pgw99@doc.ic.ac.uk>
Subject: Re: 1394
In-Reply-To: <20021202182000.A21878@morpheus>
Message-ID: <Pine.LNX.4.50.0212031143170.31889-100000@pub.doc.ic.ac.uk>
References: <F160NqFNFYBKOPvGPn3000149c0@hotmail.com> <20021202182000.A21878@morpheus>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  3 03:48:01 2002
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: a0abde01@louisville.edu, linux1394-devel@lists.sourceforge.net

Yesterday, Dan Maas wrote:

>* Ahmed Abdellatif (aaz_latif@hotmail.com) wrote:
>> I just installed linux on my laptop, but the system hangs at startup
>> when it reaches the step for ieee 1394. the laptop is sager 8500. do
>> you have a solution for this. thanks
>
>Hi Ahmed- I am forwarding this message to the linux1394-devel mailing
>list since you are more likely to find help there. It would be useful
>if you could send us the exact message that is printed before the
>crash.

I get this on my desktop machines if I have ACPI and/or APIC enabled, you
need to append:

noapic acpi=off

to the boot line.

Of course, on a laptop, disabling acpi is a really bad idea in general, so
you probably want to try just noapic first.

Regards,

Philip Willoughby

Systems Programmer, Department of Computing, Imperial College, London, UK
-- 
echo bzidd@nfo.ho.co.se | tr "bizndfohces" "pwgd9ociaku"

Why reinvent the wheel? . . . . . . . . . Because we can make it rounder...



