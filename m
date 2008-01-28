Message-ID: <479E6A3D.3090201@s5r6.in-berlin.de>
Date: Tue, 29 Jan 2008 00:50:21 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fail open() quickly if the node doesn't exist
	anymore
References: <tkrat.e1db90404aee1115@s5r6.in-berlin.de>
	<tkrat.a4603d89e4c2fde1@s5r6.in-berlin.de>
	<tkrat.340b4530dff1f75a@s5r6.in-berlin.de>
	<200801281732.03912.jwilson@redhat.com>
In-Reply-To: <200801281732.03912.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Jarod Wilson wrote:
> On Sunday 27 January 2008 12:21:56 pm Stefan Richter wrote:
>> Scenario:  Process A keeps the character device file of node N open.
>> N is being unplugged.  File /dev/fwN won't be destroyed as long as A
>> doesn't close it.  Now, process B opens /dev/fwN as well.  Previously
>> it would succeed but be unable to do any IO on it of course.  With this
>> patch, process B's open() will fail immediately with -ENODEV.

> Makes perfect sense to me, no problems with it in cursory testing.

Actually I have 2nd thoughts about it.  Clients should have a general
way to know that a device went away.  (I.e. distinguish I/O errors from
mere stale generation from I/O errors due to the node being gone for
good.)  I will check tomorrow if the ABI does this distinction already.
If yes, we don't need the patch.  (But might still need improvements in
libraw1394 or/and clients to fail fast when appropriate.)
-- 
Stefan Richter
-=====-==--- ---= ===-=
http://arcgraph.de/sr/



