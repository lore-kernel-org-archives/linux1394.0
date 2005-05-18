Message-Id: <200505181642.j4IGgqp24069@netlx014.civ.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: bus reset after adding host
MIME-Version: 1.0
In-Reply-To: <42827ECE.5070408@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 18 09:52:59 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

 How's the configrom get initialized and updated in Kernel2.4?
I saw the function hpsb_update_config_rom , but it's only used by raw1394. 
Well, ofcourse the configrom gets initialized somewhere, otherwise the
nodemgr will not
print out the businfo of each host, but I just need a pointer to the related
code. 

TIA.

Yuchen

> -----Original Message-----
> From: linux1394-devel-admin@lists.sourceforge.net 
> [mailto:linux1394-devel-admin@lists.sourceforge.net] On 
> Behalf Of Stefan Richter
> Sent: Wednesday, May 11, 2005 11:53 PM
> To: linux1394-devel@lists.sourceforge.net
> Subject: Re: bus reset after adding host
> 
> Zhang Yuchen wrote:
> > the bus reset is missing from "hpsb_add_host".
> 
> A short reset is scheduled (i.e. submitted as delayed work to a
> workqueue) whenever the config ROM was modified. This 
> includes the initial creation of the ROM as far as I understand.
> --
> Stefan Richter
> -=====-=-=-= -=-= -=-==
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by Oracle Space Sweepstakes 
> Want to be the first software developer in space?
> Enter now for the Oracle Space Sweepstakes!
> http://ads.osdn.com/?ad_id=7393&alloc_id=16281&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




