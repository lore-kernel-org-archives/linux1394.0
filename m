Message-ID: <33836.64.6.108.100.1099681555.squirrel@www.dennedy.org>
Subject: Re: pending libraw1394 release (was Re: libiec61883 update)
From: <dan@dennedy.org>
In-Reply-To: <4BD13A84-2F45-11D9-ADAD-000D935228D0@key.net>
References: <1093658780.8987.11.camel@localhost.localdomain>
        <20040924085304.0841987e.hvilleneuve@cvds.com>
        <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org>
        <20040929001232.2faaf045.hugo@hugovil.com>
        <20041006004025.50067944.hugo@hugovil.com>
        <1097128768.3676.8.camel@localhost.localdomain>
        <20041007084837.6a623d44.hugo@hugovil.com>
        <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org>
        <20041017124151.1d30f4d4.hugo@hugovil.com>
        <1098038977.5116.21.camel@localhost.localdomain>
        <41745E37.7030501@bitplanet.net>
        <1098149275.2547.10.camel@localhost.localdomain>
        <20041021225526.263311eb.hugo@hugovil.com>
        <1099178184.9917.13.camel@localhost.localdomain>
        <20041101164622.79319b05.hugo@hugovil.com>
        <1099350365.7133.12.camel@kino.dennedy.org>
        <4BD13A84-2F45-11D9-ADAD-000D935228D0@key.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  5 11:11:28 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: tgriggs@key.net
Cc: linux1394-devel@lists.sourceforge.net

Travis wrote:
> On Nov 1, 2004, at 15:06, Dan Dennedy wrote:
>> I want to get some feedback on removing the old, deprecated,
>> hardly-working raw1394_iso_write(). Also, I would like to just kill
>> tools/sendiso(). We have libiec61883, which contains code showing how
>> to
>> use the raw1394_iso_xmit_* api.
>
> The nice thing about sendiso, is that there very small and have very
> minimal stuff around the essence of iso transmission. Having to infer
> from another library where the heart and soul of what you want to get
> out of it can be kind of a pain. I use sendiso often too, to simply
> test 1394 cards/connections between two boxen. Any other tools that do
> more than they do, and I have more layers to discern what the nature of
>  the 1394 bus is.

Thank you for the feedback. I will keep it then.






