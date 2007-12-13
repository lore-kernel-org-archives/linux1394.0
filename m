Message-ID: <6d5911bf0712130148q4e160ad3pb38bc82204c8bca6@mail.gmail.com>
Date: Thu, 13 Dec 2007 10:48:46 +0100
From: "Ben Backx" <ben.backx@gmail.com>
Subject: what to do with hpsb_lock
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_14982_24561816.1197539326415"
Reply-To: ben@bbackx.com
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------=_Part_14982_24561816.1197539326415
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi guys,

I'm updating some old source code and I came across a function call to
hpsb_lock. This function is no longer in the header files, but still in
ieee1394_transactions.c, although none of the kernel functions is using it.
Now I'm wondering: can I still safely use this function? I think not, since
it's no longer in the header file (ieee1394_transactions.h), but then comes
the next question: was this function replaced by another one? Or is there
some other way to use a similar function?

Hopefully someone can help me out...


Greetings,
Ben

------=_Part_14982_24561816.1197539326415
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<div>Hi guys,</div>
<div>&nbsp;</div>
<div>I&#39;m updating some old source code and I came across a function call to hpsb_lock. This function is no longer in the header files, but still in ieee1394_transactions.c, although none of the kernel functions is using it.
</div>
<div>Now I&#39;m wondering: can I still safely use this function? I think not, since it&#39;s no longer in the header file (ieee1394_transactions.h), but then comes the next question: was this function replaced by another one? Or is there some other way to use a similar function?
</div>
<div>&nbsp;</div>
<div>Hopefully someone can help me out...</div>
<div>&nbsp;</div>
<div>&nbsp;</div>
<div>Greetings,</div>
<div>Ben</div>

------=_Part_14982_24561816.1197539326415--



