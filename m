Message-ID: <e7e642fc0606150323t23f2141bled7dbdd6d6366ee4@mail.gmail.com>
Date: Thu, 15 Jun 2006 12:23:44 +0200
From: "Hakan Ardo" <hakan@debian.org>
Sender: hakan.ardo@gmail.com
Subject: Re: [PATCH] ieee1394: support for slow links or slow 1394b phy ports
In-Reply-To: <tkrat.1c03797c41585d8a@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.1c03797c41585d8a@s5r6.in-berlin.de>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Jody McIntyre <scjody@modernduck.com>, "Robert J. Kosinski" <robk@cmcherald.com>, linux1394-devel@lists.sourceforge.net, Calculex <linux@calculex.com>

Hi,
I've now verifyied that this patch with kernel v 2.6.16.9 makes the
fiber optic port of my prosilica CV1280F camera usable. Great Work!

On 3/26/06, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> ieee1394: support for slow links or slow 1394b phy ports
>
> Add support for the following types of hardware:
>  + nodes that have a link speed < PHY speed
>  + 1394b PHYs that are less than S800 capable
>  + 1394b/1394a adapter cable between two 1394b PHYs
> Also, S1600 and S3200 are now supported if IEEE1394_SPEED_MAX is raised.

--=20
H=E5kan Ard=F6



