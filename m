From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Problems with new rawISO - API.
Message-ID: <20021126143307.C10981@morpheus>
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de> <20021126044636.A10353@morpheus> <3DE3A18A.4060806@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DE3A18A.4060806@keyww.com>; from tgriggs@keyww.com on Tue, Nov 26, 2002 at 08:30:02AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 11:34:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: "Linux1394-Devel@Lists. Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> I sent out a report on the other sample programs I had posted (satsend 
> and satget), the ones that actually upt a meaningful amount of data on 
> the bus on multiple channels. I don't know if you saw that Dan? 
> Basically, you were right about the block in read(), I switched to 
> poll/select, it still blocks, but now in poll.

Yes, thanks for the reminder. I have been very busy with other work so
I haven't had a chance to look at satsend... Single-channel
transmission and reception (howdysend/get) should work fine in all
cases. I know you are having problems with multiple channels at once
(satsend), which is not surprising since I never tested that case. I
will look at it as soon as I get some free time.

Regards,
Dan



