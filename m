From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: Dynamic ConfigROM Support
References: <E19N8nD-0007AP-00@sc8-sf-list2.sourceforge.net> <200306040845.29547.fgretief@sun.ac.za> <20030604172418.GE10102@phunnypharm.org>
In-Reply-To: <20030604172418.GE10102@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200306050941.35046.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  5 00:42:08 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Hello Ben,

On Wednesday 04 June 2003 19:24, you wrote:
>
> Looks pretty good at first glance. Question: can it be used to easily by
> nodemgr to parse configrom's from nodes into this tree format?

I have been working on the ROM parse function.  At the moment it parses only a 
local ROM, but I could extend it to read from other nodes' ROM.

> Also, I'd much rather see it converted to p1212 instead of cfrom. Also
> the init function should take the quad for the IEEE1394 ('1', '3', '9',
> '4') label as an argument to generalize this further.

Agree. The driver that initialize the ROM must supply a bus_info block that 
will be copied verbatim into the ROM.

> Glad someone is finally getting some time to do this.

My pleasure.

Cheers 
  Francois Retief 

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University




