From: Olaf Hering <olh@suse.de>
Subject: Re: [PATCH] provide MODALIAS= enviroment variable to autoload ieee1394 modules via udev
Message-ID: <20050902153202.GA15910@suse.de>
References: <20050902135008.GA11029@suse.de> <43186CFD.2050609@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43186CFD.2050609@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep  2 08:33:02 2005
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@debian.org>

 On Fri, Sep 02, Stefan Richter wrote:

> Why? Module autoloading works beautifully via hotplug and ieee1394's 
> modules map in /lib/modules/x.y.z/. It did still work in the last kernel 

I heard the future is modules.alias and this patch implements it for
ieee1394. We dont parse modules.${foo}map anymore.



