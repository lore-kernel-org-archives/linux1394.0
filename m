Message-ID: <41C7E0D4.6010207@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
References: <20041220015320.GO21288@stusta.de>	 <41C694E0.8010609@informatik.uni-bremen.de>	 <20041220175156.GW21288@stusta.de>	 <1103576759.1252.93.camel@krustophenia.net> <e2e1047f04122013493f5b0151@mail.gmail.com>
In-Reply-To: <e2e1047f04122013493f5b0151@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 21 00:40:03 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: girish wadhwani <girish.wadh@gmail.com>
Cc: Lee Revell <rlrevell@joe-job.com>, Adrian Bunk <bunk@stusta.de>, bcollins@debian.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

girish wadhwani wrote:
> 
> I don't think the symbols are an issue for the Freebob project.
> Atleast, not right now. The code doesn't use the symbols. Most of the
> driver is intended to be in userspace anyways.
> Moreover, if you are going to break in the interface, you might as
> well do it before the driver
> is written rather than after.

I also would like to write an ALSA audio driver for the Apple iSight and 
I can assure you: Removal of the exports will make this impossible to.

  /Arne



