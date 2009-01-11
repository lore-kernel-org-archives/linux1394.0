Message-ID: <4969CE1A.8010800@s5r6.in-berlin.de>
Date: Sun, 11 Jan 2009 11:46:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 06/11] firewire: cdev: add ioctls for manual iso	resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>	<tkrat.f364570373ba8da5@s5r6.in-berlin.de>	<1231643968.3538.59.camel@localhost.localdomain>
	<1231656885.3538.67.camel@localhost.localdomain>
In-Reply-To: <1231656885.3538.67.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> On Sat, 2009-01-10 at 19:19 -0800, David Moore wrote:
>>> +		ret = schedule_iso_resource(r) ? 0 : -ENOMEM;
>> I think the polarity of the conditional in the line above is backwards.
> 
> Nevermind, you had it right the first time.

which is a positive surprise to me. ;-)  Well, it would have shown up
immediately in runtime testing... which I actually undertook, though
this time days after posting the code.

BTW, would you like to have "Reviewed-by: David Moore <dcm@acm.org>"
added to those patches which you checked?  The meaning and purpose of
this tag line is explained in
http://lxr.linux.no/linux+v2.6.28/Documentation/SubmittingPatches#L408 .
-- 
Stefan Richter
-=====-==--= ---= -=-==
http://arcgraph.de/sr/



