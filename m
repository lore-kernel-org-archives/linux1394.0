Message-ID: <4E1A15F4.8070308@ladisch.de>
Date: Sun, 10 Jul 2011 23:13:24 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: list of PHY device IDs
References: <4DFF9E85.1070201@gatzka.org> <20110621100637.7e8b0017@stein>
	<4E005B0D.3080703@ladisch.de> <4E00E271.1030109@gatzka.org>
	<20110621225031.2533b3d9@stein> <4E018D4B.9090607@ladisch.de>
	<20110709233931.0bc9accd@stein>
In-Reply-To: <20110709233931.0bc9accd@stein>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
 > On Jun 22 Clemens Ladisch wrote:
 > > Thanks; added to <http://code.google.com/p/jujuutils/wiki/PhyIds>.
 > [...]
 > > Stefan, you have a big pile of PHYs; could you find out the list of
 > > actual IDs when you find the time?
 >
 > Here you go.

Big pile indeed.  :)
Many thanks!

 > timeout		Apple iSight
 > timeout		Canon MV5i MC
 > timeout		SmartDisk VST portable CD-RW FWCDRW-V8

Apparently IEEE1394-1995 PHYs without remote access packet support.

 > Those time-outs happened even with poll(..., 12345).

The PHY RESPONSE_TIME is measured in =B5s.


Regards,
Clemens



