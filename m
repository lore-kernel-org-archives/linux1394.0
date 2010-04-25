Message-ID: <4BD4C065.7040309@s5r6.in-berlin.de>
Date: Mon, 26 Apr 2010 00:21:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Configuration ROM pretty printer
References: <tkrat.fecbbb965d6de2c8@s5r6.in-berlin.de>
	<4B7DB889.4030908@s5r6.in-berlin.de>
In-Reply-To: <4B7DB889.4030908@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux1394-user@lists.sourceforge.net

Stefan Richter wrote on 2010-02-18:
>> I wrote a little utility which reads a config ROM from stdin and writes
>> an annotated human-readable representation of it to stdout.
> 
> I now added
>   - decoding of protocol version IDs,
>   - annotation of protocol-specific ROM entries of the following
>     unit architectures: DPP, IICP, IIDC 1.04...1.31, SBP-2...3,
>   - lookup of names of organizations from OUI-24 values in GUIDs,
>     specifier IDs and vendor IDs,
>   - CRC-16 verification.
> 
> The tool can be downloaded from
> http://user.in-berlin.de/~s5r6/linux1394/utils/.

Small addition a few hours ago:

To make it easy to gather a configuration ROM dump with the old ieee1394
driver stack, I added an input filter that accepts a series of quadlet
read responses from firecontrol, like such:

NODE=0
CARD=0
{
	for i in {4,5,6,7}{0,1,2,3,4,5,6,7,8,9,a,b,c,d,e,f}{0,4,8,c};
	do echo "r . $NODE 0xfffff0000$i 4";
	done
} | firecontrol $CARD | crpp

Example output:
https://bugzillafiles.novell.org/attachment.cgi?id=356688
-- 
Stefan Richter
-=====-==-=- -=-- ==-=-
http://arcgraph.de/sr/



