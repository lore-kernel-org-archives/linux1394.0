Message-ID: <3EB16F44.4060008@nospam.saturnine.org.uk>
From: Paul Black <nospam@nospam.saturnine.org.uk>
Reply-To: Paul Black <paul@saturnine.org.uk>
MIME-Version: 1.0
Subject: Re: isochronous bandwith
References: <XFMail.20030501145736.balazs.konya@quark.lu.se> <3EB159F6.3010409@gmx.de>
In-Reply-To: <3EB159F6.3010409@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 12:04:35 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Matthias Wenzel wrote:
> Hi,
> 
> 1)
> Could anyone confirm whether it is possible to transmit the full 400 
> Mbps in isochronous transfer mode.

With 1394, you're supposed to reserve bandwidth with the IRM. The
maximum amount of bandwidth that can be reserved through the IRM
corresponds to 80% of the full bus rate. I.e. iso bandwidth is 320 Mbps.
The 20% is so that there is always some async bandwidth available for
control of iso activity.

As to whether any parts of the system will actually stop you reaching
400 Mbps: I doubt if the hardware will otherwise you will not be able to
max out a 1394b bus. I don't know enough about the Linux side of things
to say if that will be an issue.

Paul




