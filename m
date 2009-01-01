Message-ID: <495D0F29.7010103@s5r6.in-berlin.de>
Date: Thu, 01 Jan 2009 19:44:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [libraw1394 PATCH] Fix stack corruption during juju
	lock	transactions
References: <1229830081.4207.9.camel@localhost.localdomain>
	<27dd34e60812291701ube37e4fte04d1864683aa57c@mail.gmail.com>
In-Reply-To: <27dd34e60812291701ube37e4fte04d1864683aa57c@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, dcm@acm.org

Dan Dennedy wrote:
> On Sat, Dec 20, 2008 at 7:28 PM, David Moore <dcm@mit.edu> wrote:
>> I've tested this briefly with an IIDC device, but it probably deserves
>> some extra testing before commit.
> 
> I tested it successfully with plugctl from libiec61883.

FWIW, I also tested it marginally now, and the diff looks good to me too.
-- 
Stefan Richter
-=====-==--= ---= ----=
http://arcgraph.de/sr/



