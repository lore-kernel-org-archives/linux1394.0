Message-ID: <5127270B.8020505@kabelmail.de>
Date: Fri, 22 Feb 2013 09:06:35 +0100
From: Ralf Moder <ralf.moder@kabelmail.de>
MIME-Version: 1.0
Subject: Fwd: Re: function call fw_iso_resource_mange(..) (core-iso.c)
	doesnotreturn
References: <512726B2.1050901@kabelmail.de>
In-Reply-To: <512726B2.1050901@kabelmail.de>
Content-Type: multipart/alternative;
	boundary="------------000800000206030402030108"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------000800000206030402030108
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit




-------- Original-Nachricht --------
Betreff: 	Re: function call fw_iso_resource_mange(..) (core-iso.c) 
doesnotreturn
Datum: 	Fri, 22 Feb 2013 09:05:06 +0100
Von: 	Ralf Moder <ralf.moder@kabelmail.de>
An: 	stefanr@s5r6.in-berlin.de



Am 18.02.2013 10:26, schrieb ralf.moder@kabelmail.de:
>
> ------------------------------------------------------------------------
> Von: stefanr@s5r6.in-berlin.de
> Gesendet: 08.02.2013 15:52
> An: ralf.moder@kabelmail.de
> Kopie: linux1394-devel@lists.sourceforge.net;stephan@gatzka.org
> Betreff: Re: function call fw_iso_resource_mange(..) (core-iso.c) 
> doesnotreturn
> ------------------------------------------------------------------------
>
> Am 08.02.2013 15:52, schrieb Stefan Richter:
>> On Feb 08ralf.moder@kabelmail.de  wrote:
>>> Detailed investigations have revealed that:
>>>
>>> The deadlock occurs whenever several bus resets occur in rapid succession.
>>> The self-id-complete interrupt is therefore repeatedly triggered and
>>> queue_work () is called. I have now printed the return value of
>>> queue_work () and if this function returns 0, this leads to deadlock.
>> Good catch.  Thank you very much for this analysis.
>>
>>> 0 means that bus_reset_work () could not be hooked into the queue because
>>> bus_reset_work () is from the previous self-id-complete interrupt still
>>> not completely gone through and is still hanging in the queue.
>>>
>>> So if a fw_run_transaction () is interrupted by the current bus reset,
>>> but the corresponding bus reset handler can not be hooked into the queue,
>>> it could come to a deadlock, right?
>> It should not deadlock.  I will need to look closer why this could happen.
>>
>>> Is it possible to run the bus_reset_work () in a tasklet, so that it can
>>> not be interrupted?
>> It was originally implemented as a tasklet, but Stephan converted it to a
>> worklet.  This change was released in kernel 3.2.  It was necessary in
>> order to implement support of the Texas Instruments TSB41BA3D phy, which
>> requires the self-ID-complete handler to call functions that may sleep.
> I once  changed  the  worklet  again  in  a tasklet  and  the result:the  deadlock  no longer occurs

I have given  now  bus_reset_work()  its own  workqueue, and  not  the global  "fw_workqueue".  The result: the deadlock no longer occurs.

> Ralf Moder
>
>
> ------------------------------------------------------------------------------
> The Go Parallel Website, sponsored by Intel - in partnership with Geeknet,
> is your hub for all things parallel software development, from weekly thought
> leadership blogs to news, videos, case studies, tutorials, tech docs,
> whitepapers, evaluation guides, and opinion stories. Check out the most
> recent posts - join the conversation now.http://goparallel.sourceforge.net/
>
>
> _______________________________________________
> mailing listlinux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




--------------000800000206030402030108
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=ISO-8859-1">
  </head>
  <body bgcolor="#FFFFFF" text="#000000">
    <br>
    <div class="moz-forward-container"><br>
      <br>
      -------- Original-Nachricht --------
      <table class="moz-email-headers-table" border="0" cellpadding="0"
        cellspacing="0">
        <tbody>
          <tr>
            <th nowrap="nowrap" valign="BASELINE" align="RIGHT">Betreff:
            </th>
            <td>Re: function call fw_iso_resource_mange(..) (core-iso.c)
              doesnotreturn</td>
          </tr>
          <tr>
            <th nowrap="nowrap" valign="BASELINE" align="RIGHT">Datum: </th>
            <td>Fri, 22 Feb 2013 09:05:06 +0100</td>
          </tr>
          <tr>
            <th nowrap="nowrap" valign="BASELINE" align="RIGHT">Von: </th>
            <td>Ralf Moder <a class="moz-txt-link-rfc2396E" href="mailto:ralf.moder@kabelmail.de">&lt;ralf.moder@kabelmail.de&gt;</a></td>
          </tr>
          <tr>
            <th nowrap="nowrap" valign="BASELINE" align="RIGHT">An: </th>
            <td><a class="moz-txt-link-abbreviated" href="mailto:stefanr@s5r6.in-berlin.de">stefanr@s5r6.in-berlin.de</a></td>
          </tr>
        </tbody>
      </table>
      <br>
      <br>
      <meta content="text/html; charset=ISO-8859-1"
        http-equiv="Content-Type">
      <div class="moz-cite-prefix">Am 18.02.2013 10:26, schrieb <a
          moz-do-not-send="true" class="moz-txt-link-abbreviated"
          href="mailto:ralf.moder@kabelmail.de">ralf.moder@kabelmail.de</a>:<br>
      </div>
      <blockquote
        cite="mid:7e6fcf1708994ff59cda69676cfda22a@kabelmail.de"
        type="cite">
        <div style="margin: 5px;padding:0;font-family: Arial; font-size:
          13px;"><br>
          <hr> Von: <a moz-do-not-send="true"
            class="moz-txt-link-abbreviated"
            href="mailto:stefanr@s5r6.in-berlin.de">stefanr@s5r6.in-berlin.de</a><br>
          Gesendet: 08.02.2013 15:52<br>
          An: <a moz-do-not-send="true"
            class="moz-txt-link-abbreviated"
            href="mailto:ralf.moder@kabelmail.de">ralf.moder@kabelmail.de</a><br>
          Kopie: <a moz-do-not-send="true"
            class="moz-txt-link-abbreviated"
            href="mailto:linux1394-devel@lists.sourceforge.net;stephan@gatzka.org">linux1394-devel@lists.sourceforge.net;stephan@gatzka.org</a><br>
          Betreff: Re: function call fw_iso_resource_mange(..)
          (core-iso.c) doesnotreturn<br>
          <hr> <br>
          <div class="moz-cite-prefix">Am 08.02.2013 15:52, schrieb
            Stefan Richter:<br>
          </div>
          <blockquote type="cite"
            cite="mid:20130208155204.77facd86@stein">
            <pre>On Feb 08 <a moz-do-not-send="true" class="moz-txt-link-abbreviated" href="mailto:ralf.moder@kabelmail.de">ralf.moder@kabelmail.de</a> wrote:
</pre>
            <blockquote type="cite">
              <pre>Detailed investigations have revealed that:

The deadlock occurs whenever several bus resets occur in rapid succession.
The self-id-complete interrupt is therefore repeatedly triggered and
queue_work () is called. I have now printed the return value of
queue_work () and if this function returns 0, this leads to deadlock.
</pre>
            </blockquote>
            <pre>Good catch.  Thank you very much for this analysis.

</pre>
            <blockquote type="cite">
              <pre>0 means that bus_reset_work () could not be hooked into the queue because
bus_reset_work () is from the previous self-id-complete interrupt still
not completely gone through and is still hanging in the queue.

So if a fw_run_transaction () is interrupted by the current bus reset,
but the corresponding bus reset handler can not be hooked into the queue,
it could come to a deadlock, right?
</pre>
            </blockquote>
            <pre>It should not deadlock.  I will need to look closer why this could happen.

</pre>
            <blockquote type="cite">
              <pre>Is it possible to run the bus_reset_work () in a tasklet, so that it can
not be interrupted?
</pre>
            </blockquote>
            <pre>It was originally implemented as a tasklet, but Stephan converted it to a
worklet.  This change was released in kernel 3.2.  It was necessary in
order to implement support of the Texas Instruments TSB41BA3D phy, which
requires the self-ID-complete handler to call functions that may sleep.
</pre>
          </blockquote>
          <pre><span id="result_box" lang="en"><span class="hps">I once</span> <span class="hps">changed</span> <span class="hps">the</span> <span class="hps">worklet</span> <span class="hps">again</span> <span class="hps">in</span> <span class="hps">a tasklet</span> <span class="hps">and</span> <span class="hps">the result</span>: <span class="hps">the</span> <span class="hps">deadlock</span> <span class="hps">no longer occurs</span></span></pre>
        </div>
      </blockquote>
      <pre><span id="result_box" class="" lang="en"><span class="hps">I have given</span> <span class="hps">now</span> <span class="hps">bus_reset_work</span><span class="hps">()</span> <span class="hps">its own</span> <span class="hps">workqueue</span><span>, and</span> <span class="hps">not</span> <span class="hps">the global</span> <span class="hps">"fw_workqueue</span><span>".</span> <span class="hps">The result</span><span class="">: the deadlock no longer occurs.</span></span></pre>
      <blockquote
        cite="mid:7e6fcf1708994ff59cda69676cfda22a@kabelmail.de"
        type="cite">
        <div style="margin: 5px;padding:0;font-family: Arial; font-size:
          13px;"> Ralf Moder</div>
        <br>
        <fieldset class="mimeAttachmentHeader"></fieldset>
        <br>
        <pre wrap="">------------------------------------------------------------------------------
The Go Parallel Website, sponsored by Intel - in partnership with Geeknet, 
is your hub for all things parallel software development, from weekly thought 
leadership blogs to news, videos, case studies, tutorials, tech docs, 
whitepapers, evaluation guides, and opinion stories. Check out the most 
recent posts - join the conversation now. <a moz-do-not-send="true" class="moz-txt-link-freetext" href="http://goparallel.sourceforge.net/">http://goparallel.sourceforge.net/</a></pre>
        <br>
        <fieldset class="mimeAttachmentHeader"></fieldset>
        <br>
        <pre wrap="">_______________________________________________
mailing list <a moz-do-not-send="true" class="moz-txt-link-abbreviated" href="mailto:linux1394-devel@lists.sourceforge.net">linux1394-devel@lists.sourceforge.net</a>
<a moz-do-not-send="true" class="moz-txt-link-freetext" href="https://lists.sourceforge.net/lists/listinfo/linux1394-devel">https://lists.sourceforge.net/lists/listinfo/linux1394-devel</a>
</pre>
      </blockquote>
      <br>
      <br>
    </div>
    <br>
  </body>
</html>

--------------000800000206030402030108--




