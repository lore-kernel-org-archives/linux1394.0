Message-ID: <47565FAC.8070801@s5r6.in-berlin.de>
Date: Wed, 05 Dec 2007 09:22:04 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com>
	<4754741F.50505@s5r6.in-berlin.de>	<4755C9F7.6090700@s5r6.in-berlin.de>
	<47560512.3030203@redhat.com>
In-Reply-To: <47560512.3030203@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

> Stefan Richter wrote:
>> Now I also tested coriander from CVS with libdc1394 from SVN.  The
>> camera, an Unibrain Fire-i, is detected and can be controlled on all
>> hosts, according to the status LED of the camera.  But
>>   - x86-64 + FW323 (OHCI 1.0),
>>   - i586 + VT6307 (OHCI 1.1),
>>   - i586 + VT6306 (OHCI 1.0),
>>   - i586 + NEC (OHCI 1.0)
>> don't receive any frames.  No error messages from coriander.
>>
>> Only i586 + TSB82AA2 (OHCI 1.1) works.

PS:

On the positive side, it's per se not a problem with your OHCI 1.0
patch, as you can see from my trouble with the other OHCI 1.1
controller.  The TSB82AA2 is of course a 1394b controller; I don't know
if this plays a role.

I didn't test coriander + libdc1394 with the old stack on the x86-64 box
yet.  I had minor difficulties with compilation and installation of
CVS-coriander which I should report to the appropriate list sometime,
but coriander ran OK nevertheless with the old stack with each of the
cards of the i586 PC.

Before going to CVS-coriander and SVN-libdc1394 I tried to build
coriander and libdc1394 from -rc tarballs, but I picked a libdc1394
tarball too new for the last -rc of coriander and then decided to try
the bleeding edge of both of them instead of downgrading libdc1394.
-- 
Stefan Richter
-=====-=-=== ==-- --=-=
http://arcgraph.de/sr/



