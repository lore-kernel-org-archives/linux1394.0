Message-ID: <42501D18.1090608@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: How to debug device with 'Error parsing configrom' error?
References: <19582.192.91.147.36.1112109556.squirrel@192.91.147.36>    <1112122427.7631.19.camel@kino.dennedy.org>    <43825.192.91.147.36.1112127318.squirrel@192.91.147.36>    <20050329202049.GL23313@phunnypharm.org> <2904.192.91.147.34.1112310835.squirrel@192.91.147.34>
In-Reply-To: <2904.192.91.147.34.1112310835.squirrel@192.91.147.34>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  3 09:44:07 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Brian Wagener wrote:
> I installed kernel 2.6.11 and I get the same error.

Note that this error actually means "failed to fetch configrom" most of 
the times.

> Below is the debug, what should I look at?

Looks a bit confusing. Could you describe what actions you took when 
this log was created? Did you do something (connect or disconnect 
devices) during these 12 seconds which were logged?
-- 
Stefan Richter
-=====-=-=-= -=-- ---==
http://arcgraph.de/sr/



