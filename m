From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <NDBBLGIKBJENLAMOLFHGEENLDJAB.mknecht@controlnet.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGEENLDJAB.mknecht@controlnet.com>
MIME-Version: 1.0
Message-Id: <200310282026.38483.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 28 12:30:30 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Tuesday 28 October 2003 17:01, Mark Knecht wrote:
> > Andrew - can you tell who's Phy is on this motherboard? I'm
> > assuming that nVidea did not integrate the Phy into their chipset
> > and are using some external Phy?
>
> Andrew,
>    We should probably double check some data. I'm looking at purchasing the
> Asus A7N8X Deluxe motherboard, which uses the nForce2 chipset. According to
> the NewEgg spec sheet on this motherboard it uses the 'MCP-T' integrated
> OHCI controller  with a  Realtek Phy, chip number 8801B.
>
> http://www.realtek.com.tw/products/products1-2.aspx?modelid=23
>
> What motherboard and Phy are you using?

I'm using a Epox 8RDA+ motherboard.It has an MCP-T south bridge. The PHY is... 
RT8801B. Aha.

I connected the two machines together. Neither saw each other. 

Next step: some PHY register dumping code. Maybe its the RT8801B thats the 
problem here.. hmm...




