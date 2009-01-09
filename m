Message-ID: <4967C90B.9090606@s5r6.in-berlin.de>
Date: Fri, 09 Jan 2009 23:00:43 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous resource
	management
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>	
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>	
	<1231404355.18613.68.camel@localhost.localdomain>	
	<4965D58E.1050606@s5r6.in-berlin.de>	
	<1231531501.3434.9.camel@localhost.localdomain>	
	<4967B0E7.6090309@s5r6.in-berlin.de>
	<1231537335.3363.3.camel@localhost.localdomain>
In-Reply-To: <1231537335.3363.3.camel@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dcm@acm.org
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

David Moore wrote:
> The attached code will cause the crash for me pretty reliably after
> about 5-6 runs.  This is with 2.6.28 test branch.

Not yet for me.  I'll recompile my kernel with all debug options off;
maybe it's a relativistic bug.
-- 
Stefan Richter
-=====-==--= ---= -=--=
http://arcgraph.de/sr/



