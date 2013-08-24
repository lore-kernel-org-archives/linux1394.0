Date: Sat, 24 Aug 2013 11:57:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: About libraw1394
Message-ID: <20130824115735.71a579d5@stein>
In-Reply-To: <CAKx5OMabs34LxGbCT2HmO2BDSubbB4YfZehEj5WE1U9_jRWJbg@mail.gmail.com>
References: <CAKx5OMabs34LxGbCT2HmO2BDSubbB4YfZehEj5WE1U9_jRWJbg@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vladimir Romanov <blueboar2@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

(Adding Cc: linux1394-devel)

On Aug 06 Vladimir Romanov wrote:
> Hello, *Stefan Richter
> 
> *
> *I am trying to use your libraw1394, but it does not work for me. I patched
> it and it finally works. I want to ask you, am i right, and if yes, then
> could you add patch to git at kernel.org?
> 
> *
> *In tools/dumpiso.c there is statement
> *
> *handle = raw1394_new_handle(). OK.
> 
> *
> *In raw1394_new_handle() at src/dispatch.c there is statement
> *
> *ieee1394_handle = ieee1394_new_handle()
> and next
> *
> *if (!ieee1394_handle) goto try_fw;
> 
> *
> *I'm having fw. So, this statement works, and i'm goto try_fw, where i get
> the handle. Hooray?! NOT! Because ieee1394_new_handle changes errno
> variable to "File not found". Of course it is not found, i'm using fw1
> device. But it is changed, and later, in tools/dumpiso.c there is
> 
> *
> *if (errno) {perror("raw1394_set_port"); exit(1);}
> 
> *
> *It is wrong. Raw1394_set_port worked perfectly. But errno is not success
> still from ieee1394_new_handle call. So, program is not working and writes
> "File not found"
> 
> *
> *Yours, Vladimir Romanov, Kurgan City, User of Libraw1394
> *

Sorry for letting you wait for a response for so long; my dayjob is
keeping me rather busy lately.

You are absolutely correct that dumpiso cannot work this way.  The same
issue exists in sendiso.  I believe to remember that a similar bug was
found and fixed a long time ago in some FFADO code.

Did you patch src/dispatch.c or tools/dumpiso.c?  In my opinion, the
latter needs to be fixed, as well as tools/sendiso.c.  I will be replying
with a proposed patch shortly.
-- 
Stefan Richter
-=====-===-= =--- ==---
http://arcgraph.de/sr/



