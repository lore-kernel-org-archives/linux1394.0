Message-ID: <4A9411A4.7070100@s5r6.in-berlin.de>
Date: Tue, 25 Aug 2009 18:30:28 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Ricoh R5C832, any known problems with new stack?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	<4A7CB515.9080802@s5r6.in-berlin.de>
	<4A9405B2.5030606@cam.ac.uk>
In-Reply-To: <4A9405B2.5030606@cam.ac.uk>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Cameron <jic23@cam.ac.uk>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Cameron wrote:
> I'm never getting any frames whatsoever from this one.

# echo 4 > /sys/module/firewire_ohci/parameters/debug

switches interrupt event logging on.  Watch the kernel log for "IR" events.
-- 
Stefan Richter
-=====-==--= =--- ==--=
http://arcgraph.de/sr/



