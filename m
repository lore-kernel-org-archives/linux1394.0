Message-ID: <d120d50005020806122befb341@mail.gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Reply-To: dtor_core@ameritech.net
Subject: Re: TSB43AB22/A Toshiba patch
In-Reply-To: <Pine.LNX.4.61.0502080802200.21283@vista.rtm.home>
Mime-Version: 1.0
References: <Pine.LNX.4.61.0502080802200.21283@vista.rtm.home>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 06:13:16 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rob Miller <rob@janerob.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 8 Feb 2005 13:13:51 +0100 (WAT), Rob Miller <rob@janerob.com> wrote:
> 
> +static int toshiba __initdata = 0;
> +module_param(toshiba, bool, 0);
> +MODULE_PARM_DESC(toshiba, "Toshiba Legacy-Free BIOS workaround (default=0).");
> +

Hi,

This is probably best done using DMI parser to automatically detect
affected boxes and apply the workaround instead of having module
parameter.

-- 
Dmitry



