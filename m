Subject: Re: Problems with new rawISO - API.
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3DE3A18A.4060806@keyww.com>
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de>
	 <20021126044636.A10353@morpheus>  <3DE3A18A.4060806@keyww.com>
Message-Id: <1038339896.19637.363.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 11:54:04 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: "Linux1394-Devel@Lists.   Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>, kuebler@ira.uka.de

On Tue, 2002-11-26 at 11:30, Travis Griggs wrote:
> Dan, those are the programs I put together (howdysend and howdyget).
> 
> Carsten, those programs are for testing ISO xmit/rcv between two PCs (or 
> between two 1394 cards in the same PC). When they work, you should be 
> able to start howdysend (ISOPutter) in one terminal and howdyget 
> (ISOGetter) in another terminal. In the get terminal, you should see a 
> quickly repeating stream of Hello World XXXXXXXX where XXXXXXXX is an 
> incrementing hex value. Good luck.

Okay, I just tested between 2 cards, and it they are working fine for me
too. Carsten, once you see ISOGetter/howdyget working in the console, I
recommend you redirect the output to a text file, and then view it.
Otherwise, the odd output to the console may deceive you.





