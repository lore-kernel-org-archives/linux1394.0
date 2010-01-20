Message-ID: <20100120002643.27776.qmail@stuge.se>
Date: Wed, 20 Jan 2010 01:26:43 +0100
From: Peter Stuge <peter@stuge.se>
Subject: Re: /dev/fw major not constant
References: <31997332.191701263902908892.JavaMail.www@wsfrf1114>
MIME-Version: 1.0
In-Reply-To: <31997332.191701263902908892.JavaMail.www@wsfrf1114>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

paul.chavent@fnac.net wrote:
> I'am using the new fw drivers on an embedded linux system. I don't
> want to use udev, so i have a /dev/ tree populated by hand once and
> for all.

Maybe mdev will suit you. I think it's a good idea to handle some
things dynamically. I don't know if you need to, for the fw stack.


//Peter



