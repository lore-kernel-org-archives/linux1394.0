Message-ID: <42199677.6080407@mpifr-bonn.mpg.de>
From: Edmund Nussbaum <en@mpifr-bonn.mpg.de>
MIME-Version: 1.0
Subject: Re: SedNet
References: <Pine.LNX.4.58.0502181400570.31836@wormwood.cs.yorku.ca>
In-Reply-To: <Pine.LNX.4.58.0502181400570.31836@wormwood.cs.yorku.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 21 00:07:08 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Andrew Hogue wrote:
> I was just wondering if I could get anybody's opinion on :
> http://www.mindready.com/documents/embedded/Embedded_software_SedNetLLA.pdf
> 
> It says there is a linux port, but I'm not sure if provide any more
> functionality or speed than the current firewire drivers...

Hi,
I know SedNet only as software (driver and lib) for WinNT. I would be
not so sure that it really works with Linux. But my experience with
SedNet was some years ago and not very intensive.

What I really very like are these embedded boards from Mindready. We
are using them to put the images of our astronomical cameras onto a
firewire bus. I control the boards by directly writing to their link
layer chips via the bus. I use libraw1394 for doing this.

eddy





