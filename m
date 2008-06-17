Message-ID: <4858187D.7080904@s5r6.in-berlin.de>
Date: Tue, 17 Jun 2008 22:03:09 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Plug dir leak and initialize data structs
References: <200806171207.47258.jwilson@redhat.com>	<485806EA.1000600@s5r6.in-berlin.de>
	<200806171532.43713.jwilson@redhat.com>
In-Reply-To: <200806171532.43713.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> On Tuesday 17 June 2008 02:48:10 pm Stefan Richter wrote:
>> At least one crash remains though.  When I click on a preview picture in
>>   the timeline window, I get
...
>> kino: ieee1394io.cc:1416: bool iec61883Writer::Open(bool): Assertion
>> `m_handle == 0' failed.
>> Aborted
> 
> Is this with cvs kino and/or with any of the additional patches Philippe 
> posted to the kino-dev list earlier today?

It's Gentoo's kino-1.3.0.

(I have potential to optimize my test and issue reporting processes.)
-- 
Stefan Richter
-=====-==--- -==- =---=
http://arcgraph.de/sr/



