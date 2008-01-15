Message-ID: <478CF710.10701@s5r6.in-berlin.de>
Date: Tue, 15 Jan 2008 19:10:24 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 2/7] ieee1394 : use class iteration api
References: <20080112095008.GB2893@darkstar.te-china.tietoenator.com>
	<a8e1da0801150038p242c8717k9db373b1beb2404d@mail.gmail.com>
In-Reply-To: <a8e1da0801150038p242c8717k9db373b1beb2404d@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dave Young <hidave.darkstar@gmail.com>
Cc: gregkh@suse.de, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Dave Young wrote:
> Is it right for me to put_device after class_find_device at following point?

Yes, that's right.
-- 
Stefan Richter
-=====-==--- ---= -====
http://arcgraph.de/sr/



