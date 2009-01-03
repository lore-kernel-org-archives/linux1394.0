Message-ID: <495F976C.8030105@s5r6.in-berlin.de>
Date: Sat, 03 Jan 2009 17:50:52 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/2] ieee1934: dv1394 interrupt enabling/disabling broken
	on big-endian
References: <1229210489.11257.16.camel@brick>	<4944561D.4010608@s5r6.in-berlin.de>	<20081213204137.d150645c.billfink@mindspring.com>	<49446923.5040606@s5r6.in-berlin.de>	<20081223172300.5bd19846.billfink@mindspring.com>
	<20081225220244.1eacb39d.billfink@mindspring.com>
In-Reply-To: <20081225220244.1eacb39d.billfink@mindspring.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Harvey Harrison <harvey.harrison@gmail.com>

Bill Fink wrote on 2008-12-26:
> Good news.  I finally got a chance to test the patch on my kernel,
> and live DV viewing using xine still worked fine.

Thanks a lot.  If you don't mind, I'll add "Tested-by: Bill Fink
<billfink@mindspring.com>" to the changelog when I enqueue this for
Linus, and add a note that it actually worked for you before as well as
after this patch.
-- 
Stefan Richter
-=====-==--= ---= ---==
http://arcgraph.de/sr/



