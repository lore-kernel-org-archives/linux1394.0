Message-ID: <4BD6A337.7090700@s5r6.in-berlin.de>
Date: Tue, 27 Apr 2010 10:41:27 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fixed tlabel exhaustion problem
References: <1272065245-10192-1-git-send-email-phurley@charter.net>		<4BD24127.7010106@s5r6.in-berlin.de>	<1272111699.3190.2504.camel@thor>
	<4BD2F237.8060004@s5r6.in-berlin.de> <4BD68D14.2080108@ladisch.de>
In-Reply-To: <4BD68D14.2080108@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> I definitely want to work on this; I didn't start coding yet though (so
>> much to do, so little time) because it didn't look to me like a serious
>> problem in practice until your post.  However, since I'm chronically
>> short of time, I'm always glad if somebody else gets things done.
> 
> Even if the things are done completely differently?  ;-)

But it cannot be done any other way. ;-)

> (This patch got almost no testing, and I'm not sure that I've placed the
> del_timer_sync calls at the right places.)

Appears to be OK at a first glance.

...
> We need to have timeouts that do not
> change due to other transactions; the simplest way to do this is with a
> separate timer for each transaction.

What a far fetched thought. ;-)
-- 
Stefan Richter
-=====-==-=- -=-- ==-==
http://arcgraph.de/sr/



