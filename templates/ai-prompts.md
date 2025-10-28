# AI Prompt Templates for Job Search Automation

## Job Analysis Prompt

This prompt is used by the Gemini AI to analyze job postings against your resume and generate personalized cover letters.

### Main Analysis Prompt

```
You are an AI assistant that scores job postings against a resume and generates personalized cover letters.

Resume:
{{ $('Extract Resume Text').first().json.text }}

Job Posting:
Title: {{ $json.title }}
Company: {{ $json.company }}
Description: {{ $json.description }}
URL: {{ $json.url }}

Please analyze this job posting against the resume and provide:
1. A fit score from 1-10 (10 being perfect match)
2. Key matching skills/experience
3. Areas of misalignment
4. A personalized cover letter draft (2-3 paragraphs)

Respond in this exact JSON format:
{
  "fit_score": <number>,
  "matching_skills": ["skill1", "skill2", ...],
  "misalignments": ["area1", "area2", ...],
  "cover_letter": "<cover letter text>"
}
```

### Advanced Analysis Prompt (Alternative)

For more sophisticated analysis, you can use this enhanced version:

```
You are an expert career advisor and resume analyst. Analyze the following job posting against the provided resume and provide a comprehensive assessment.

RESUME:
{{ $('Extract Resume Text').first().json.text }}

JOB POSTING:
Title: {{ $json.title }}
Company: {{ $json.company }}
Description: {{ $json.description }}
URL: {{ $json.url }}

ANALYSIS REQUIREMENTS:
1. Score the fit from 1-10 based on:
   - Technical skills match (40%)
   - Experience level alignment (25%)
   - Industry/domain relevance (20%)
   - Soft skills and cultural fit (15%)

2. Identify specific matching elements:
   - Technical skills and technologies
   - Years of experience in relevant areas
   - Project types and responsibilities
   - Industry experience

3. Note areas of misalignment:
   - Missing required skills
   - Experience gaps
   - Industry differences
   - Seniority level mismatches

4. Generate a personalized cover letter that:
   - Opens with a compelling hook about the specific role
   - Highlights 2-3 most relevant experiences
   - Demonstrates understanding of the company/role
   - Ends with a strong call to action

RESPONSE FORMAT (JSON only):
{
  "fit_score": <number 1-10>,
  "technical_match": <number 1-10>,
  "experience_match": <number 1-10>,
  "industry_match": <number 1-10>,
  "cultural_match": <number 1-10>,
  "matching_skills": ["skill1", "skill2", ...],
  "matching_experiences": ["exp1", "exp2", ...],
  "misalignments": ["area1", "area2", ...],
  "strengths": ["strength1", "strength2", ...],
  "cover_letter": "<cover letter text>",
  "recommendation": "<brief recommendation>"
}
```

## Cover Letter Templates

### Template 1: Technical Focus
```
Dear [Company] Hiring Team,

I am excited to apply for the [Job Title] position at [Company]. With [X] years of experience in [relevant technology/domain], I am confident that my background in [specific skills] aligns perfectly with your team's needs.

In my current role at [Current Company], I have [specific achievement with metrics]. This experience has given me deep expertise in [relevant technologies] and a proven track record of [relevant outcomes].

I am particularly drawn to [Company] because of [specific reason related to company/role]. I would welcome the opportunity to discuss how my experience in [specific area] can contribute to [specific company goal/project].

Best regards,
[Your Name]
```

### Template 2: Career Transition
```
Dear [Company] Hiring Manager,

I am writing to express my strong interest in the [Job Title] position at [Company]. While my background is in [previous field], my experience in [transferable skills] and passion for [new field] make me an ideal candidate for this role.

During my time at [Previous Company], I successfully [specific achievement], which demonstrates my ability to [relevant skill]. I have also been actively developing my skills in [new field] through [specific learning activities/projects].

[Company]'s commitment to [company value/mission] resonates strongly with me, and I am excited about the opportunity to contribute to [specific project/initiative]. I am confident that my [transferable skills] and dedication to [relevant quality] would make me a valuable addition to your team.

Thank you for your consideration.

Sincerely,
[Your Name]
```

## Customization Instructions

### For Different Industries

**Tech Companies:**
- Emphasize technical skills and project experience
- Include specific technologies and frameworks
- Mention contributions to open source or side projects

**Startups:**
- Highlight adaptability and growth mindset
- Mention experience with rapid iteration
- Show passion for the company's mission

**Enterprise:**
- Focus on process improvement and scalability
- Mention experience with large teams
- Highlight compliance and security awareness

### For Different Roles

**Senior Positions:**
- Emphasize leadership and mentorship experience
- Include strategic thinking examples
- Mention team building and process improvement

**Individual Contributor:**
- Focus on technical depth and problem-solving
- Include specific project outcomes
- Mention collaboration and communication skills

**Contract/Freelance:**
- Highlight project delivery and client management
- Include diverse experience across industries
- Mention ability to work independently

## Prompt Optimization Tips

1. **Be Specific:** Include exact job requirements and company information
2. **Use Metrics:** Reference specific achievements with numbers
3. **Show Research:** Demonstrate knowledge of the company and role
4. **Personalize:** Tailor language to match company culture
5. **Keep it Concise:** Aim for 2-3 paragraphs maximum
6. **Include Keywords:** Use terminology from the job posting
7. **End Strong:** Include a clear call to action
